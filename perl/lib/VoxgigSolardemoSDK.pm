# VoxgigSolardemo SDK

use strict;
use warnings;

use File::Basename ();
use Cwd ();
use Scalar::Util ();

package VoxgigSolardemoSDK;

our $VERSION = '0.0.1';

our $DIR;
BEGIN { $DIR = File::Basename::dirname(Cwd::abs_path(__FILE__)) }

require(Cwd::abs_path("$DIR/Voxgig/Struct.pm"));
require(Cwd::abs_path("$DIR/../core/helpers.pm"));
require(Cwd::abs_path("$DIR/../core/utility_type.pm"));
require(Cwd::abs_path("$DIR/../core/spec.pm"));
require(Cwd::abs_path("$DIR/../core/error.pm"));

# Load utility registration
require(Cwd::abs_path("$DIR/../utility/register.pm"));
require(Cwd::abs_path("$DIR/../utility/option.pm"));

# Load config and features
require(Cwd::abs_path("$DIR/../config.pm"));
require(Cwd::abs_path("$DIR/../feature/base_feature.pm"));
require(Cwd::abs_path("$DIR/../features.pm"));

sub new {
  my ($class, $options) = @_;
  $options = {} unless defined $options;

  my $self = bless {
    mode => 'live',
    features => [],
    options => undef,
  }, $class;

  my $utility = VoxgigSolardemoUtility->new;
  $self->{_utility} = $utility;

  # The process-wide config (sdkgen rung L2): read-only on the request path,
  # so every client shares one rather than rebuilding it.
  my $config = VoxgigSolardemoConfig::shared_config();

  $self->{_rootctx} = $utility->{make_context}->({
    'client' => $self,
    'utility' => $utility,
    'config' => $config,
    'options' => $options,
    'shared' => {},
  }, undef);

  $self->{_options} = $utility->{make_options}->($self->{_rootctx});

  # The caller's copy, which takes no new map. The client reads _options, so
  # a write inside it changes no request and nothing options returns. It
  # is not locked, since a locked hash dies on a read of an absent key.
  $self->{options} = Voxgig::Struct::clone($self->{_options});
  Internals::SvREADONLY($self->{options}, 1);

  my $rootctx = $self->{_rootctx};

  if (VoxgigSolardemoHelpers::is_true(VoxgigSolardemoOption::feature_option($rootctx, 'test', 'active'))) {
    $self->{mode} = 'test';
  }

  # The root context holds a copy of its own and takes no other map, so no
  # write into its options reaches the maps the option table reads.
  $self->{_rootctx}{options} = Voxgig::Struct::clone($self->{_options});
  $self->{_rootctx}->fix_options;

  # Add features in the resolved order (make_options records an explicit
  # array order, else defaults to test-first). Ordering matters: the `test`
  # feature installs the base mock transport and the features whose model
  # declares `transport: 'wrap'` wrap whatever is current, so `test`
  # must be added before them to sit at the base of the wrapper chain.
  my $featureorder = VoxgigSolardemoOption::option($rootctx, $VoxgigSolardemoOption::DERIVED{featureorder});
  $featureorder = [] unless Voxgig::Struct::islist($featureorder);
  my $extend = VoxgigSolardemoOption::option($rootctx, $VoxgigSolardemoOption::OPTION{extend});
  my @extend = grep { Scalar::Util::blessed($_) && $_->can('get_name') }
    (Voxgig::Struct::islist($extend) ? @$extend : ());
  my $active = sub {
    return VoxgigSolardemoHelpers::is_true(VoxgigSolardemoOption::feature_option($rootctx, $_[0], 'active'));
  };
  my %placed;
  for my $fname (@$featureorder) {
    next unless $active->($fname);
    my $gen = VoxgigSolardemoFeatures::make_feature($fname);
    # An active name with no generated class is legal when an
    # extend-supplied instance carries that name (station's adopt path):
    # the instance takes the slot the order gives its name.
    my ($carried) = $gen->get_name eq $fname ? () :
      grep { $_->get_name eq $fname } @extend;
    if ($carried) {
      $placed{ Scalar::Util::refaddr($carried) } = 1;
      $utility->{feature_add}->($self->{_rootctx}, $carried);
      next;
    }
    $utility->{feature_add}->($self->{_rootctx}, $gen);
  }

  # An extend feature is active by its option, else by its own flag.
  my $ext_active = sub {
    my ($f) = @_;
    my $fa = VoxgigSolardemoOption::feature_option($rootctx, $f->get_name, 'active');
    return VoxgigSolardemoHelpers::is_true($fa) if defined $fa;
    return $f->can('get_active') && VoxgigSolardemoHelpers::is_true($f->get_active);
  };
  for my $f (@extend) {
    next if $placed{ Scalar::Util::refaddr($f) } || !$ext_active->($f);
    $utility->{feature_add}->($self->{_rootctx}, $f);
  }

  # A signer wraps the base transport wherever it sits in the order: it
  # inits after the last base feature and before every wrapping one.
  my $role = sub {
    my ($f) = @_;
    return '' unless Scalar::Util::blessed($f) && $f->can('get_name');
    VoxgigSolardemoHelpers::gpath($config, 'feature.' . $f->get_name . '.transport') // '';
  };
  my @rest = grep { 'sign' ne $role->($_) } @{ $self->{features} };
  my ($last) = reverse grep { 'base' eq $role->($rest[$_]) } 0 .. $#rest;
  splice @rest, (defined $last ? $last + 1 : 0), 0,
    grep { 'sign' eq $role->($_) } @{ $self->{features} };
  for my $f (@rest) {
    $utility->{feature_init}->($self->{_rootctx}, $f);
  }

  $utility->{feature_hook}->($self->{_rootctx}, 'PostConstruct');

  return $self;
}

sub options {
  my ($self) = @_;
  my $out = Voxgig::Struct::clone($self->{_options});
  return Voxgig::Struct::ismap($out) ? $out : {};
}

sub get_utility {
  my ($self) = @_;
  return VoxgigSolardemoUtility->copy($self->{_utility});
}

sub get_root_ctx {
  my ($self) = @_;
  return $self->{_rootctx};
}

# Builds the file sources a binary field or a raw body takes, per client:
# `$client->binary->bytes($data, { name => ..., type => ... })`; `stream`
# and `path` belong to the binary feature's plugins.
sub binary {
  my ($self) = @_;
  return ref $self ? ($self->{_binary_sources} //= VoxgigSolardemoBinary->for_client($self))
    : 'VoxgigSolardemoBinary';
}

# The options and the root context both hold the credential, so the
# client's printed form is its name alone; `options` is the documented
# way to read them back.
sub TO_JSON {
  return { 'name' => 'VoxgigSolardemo' };
}

sub to_string {
  my ($self) = @_;
  return 'VoxgigSolardemo ' . Voxgig::Struct::jsonify($self->TO_JSON);
}

# The LIVE Sekreto instance: for arbitrary secrets and redaction.
#
#   $sdk->secrets->get('db.password')
#   $sdk->secrets->redactall($logline)
#
# Never a clone: sekreto holds provider state (caches, vault
# leases) that has to stay live to be worth anything.
sub secrets {
  my ($self) = @_;
  my $f = $self->{_secrets};
  return defined $f ? $f->sekreto : undef;
}

sub prepare {
  my ($self, $fetchargs) = @_;
  my $utility = $self->{_utility};
  $fetchargs = {} unless defined $fetchargs;

  my $ctrl = VoxgigSolardemoHelpers::to_map(
    VoxgigSolardemoHelpers::gp($fetchargs, 'ctrl')) || {};

  my $ctx = $utility->{make_context}->({
    'opname' => 'prepare',
    'ctrl' => $ctrl,
  }, $self->{_rootctx});

  my $path = VoxgigSolardemoHelpers::gp($fetchargs, 'path');
  $path = '' unless defined $path && !ref $path;
  my $method_val = VoxgigSolardemoHelpers::gp($fetchargs, 'method');
  $method_val = 'GET' unless defined $method_val && !ref $method_val && '' ne $method_val;
  $method_val = uc $method_val;
  unless (VoxgigSolardemoOption::allows(
    VoxgigSolardemoOption::option($ctx, $VoxgigSolardemoOption::DERIVED{allowmethod}), $method_val)) {
    my $allow_method = VoxgigSolardemoOption::option($ctx, $VoxgigSolardemoOption::OPTION{'allow.method'});
    $allow_method = '' unless defined $allow_method && !ref $allow_method;
    die $ctx->make_error('spec_method_allow', "Method \"$method_val\" not allowed by SDK option "
      . $VoxgigSolardemoOption::OPTION{'allow.method'}{path} . " value: \"$allow_method\"");
  }
  my $params = VoxgigSolardemoUtilities::direct_params($ctx, $path,
    VoxgigSolardemoHelpers::to_map(VoxgigSolardemoHelpers::gp($fetchargs, 'params')));
  my $query = VoxgigSolardemoHelpers::to_map(
    VoxgigSolardemoHelpers::gp($fetchargs, 'query')) || {};
  my $headers = $utility->{prepare_headers}->($ctx);

  my $base = VoxgigSolardemoOption::option($ctx, $VoxgigSolardemoOption::OPTION{base});
  $base = '' unless defined $base && !ref $base;
  my $prefix = VoxgigSolardemoOption::option($ctx, $VoxgigSolardemoOption::OPTION{'path.prefix'});
  $prefix = '' unless defined $prefix && !ref $prefix;
  my $suffix = VoxgigSolardemoOption::option($ctx, $VoxgigSolardemoOption::OPTION{'path.suffix'});
  $suffix = '' unless defined $suffix && !ref $suffix;

  $ctx->{spec} = VoxgigSolardemoSpec->new({
    'base' => $base, 'prefix' => $prefix, 'suffix' => $suffix,
    'path' => $path, 'method' => $method_val,
    'params' => $params, 'query' => $query, 'headers' => $headers,
    'body' => VoxgigSolardemoHelpers::gp($fetchargs, 'body'),
    'step' => 'start',
  });

  # Merge user-provided headers.
  my $uh = VoxgigSolardemoHelpers::gp($fetchargs, 'headers');
  if (Voxgig::Struct::ismap($uh)) {
    $ctx->{spec}{headers}{$_} = $uh->{$_} for keys %$uh;
  }

  # A raw request has no point to declare its response type, so it asks
  # for the JSON it reads: an API that negotiates on Accept otherwise
  # answers in its own default format. A caller's own accept wins.
  $ctx->{spec}{headers}{'accept'} = 'application/json'
    unless grep { 'accept' eq lc $_ } keys %{ $ctx->{spec}{headers} };

  my (undef, $err) = $utility->{prepare_auth}->($ctx);
  die $err if $err;

  # make_fetch_def returns a (fetchdef, err) tuple; destructure it and
  # return just the fetchdef hashref (dying on error) so callers -
  # including direct(), which indexes fetchdef->{url} - receive a hashref,
  # mirroring the ts/py/rb prepare().
  my ($fetchdef, $fd_err) = $utility->{make_fetch_def}->($ctx);
  die $fd_err if $fd_err;

  return $fetchdef;
}

# Raw endpoint access is operator-controllable, like every entity op.
# Blocking it means denying BOTH the 'direct' and 'graphql' tokens, since
# either one reaches the same endpoint.
sub direct {
  my ($self, $fetchargs) = @_;

  return $self->_op_denied('direct') unless $self->_op_allowed('direct');

  return $self->_raw_request($fetchargs);
}

# Is this raw-access op permitted by the SDK's allow.op option?
sub _op_allowed {
  my ($self, $op) = @_;
  return VoxgigSolardemoOption::allows(
    VoxgigSolardemoOption::option($self->{_rootctx}, $VoxgigSolardemoOption::DERIVED{allowop}), $op);
}

sub _op_denied {
  my ($self, $op) = @_;
  my $allow = VoxgigSolardemoOption::option($self->{_rootctx}, $VoxgigSolardemoOption::OPTION{'allow.op'});
  $allow = '' unless defined $allow && !ref $allow;
  return {
    'ok' => 0,
    'err' => "VoxgigSolardemoSDK: $op: operation not allowed by" .
      ' SDK option ' . $VoxgigSolardemoOption::OPTION{'allow.op'}{path} . " value: \"$allow\"",
  };
}

# Ungated request path shared by direct and graphql, each of which checks its
# own allow.op token first. Private, rather than a flag on fetchargs: a
# caller-supplied marker would let anyone opt straight back out of the gate
# by passing it.
sub _raw_request {
  my ($self, $fetchargs) = @_;
  my $utility = $self->{_utility};

  # direct() is the raw-HTTP escape hatch: it always returns a result hash
  # ({ ok => ..., ... }) and never dies. prepare() dies on error, so trap
  # that and surface it in the hash.
  my $fetchdef = eval { $self->prepare($fetchargs) };
  if (my $prep_err = $@) {
    return { 'ok' => 0, 'err' => $prep_err };
  }

  $fetchargs = {} unless defined $fetchargs;
  my $ctrl = VoxgigSolardemoHelpers::to_map(
    VoxgigSolardemoHelpers::gp($fetchargs, 'ctrl')) || {};

  my $ctx = $utility->{make_context}->({
    'opname' => 'direct',
    'ctrl' => $ctrl,
  }, $self->{_rootctx});

  my $url = defined $fetchdef->{url} ? $fetchdef->{url} : '';
  my ($fetched, $fetch_err) = $utility->{fetcher}->($ctx, $url, $fetchdef);

  if ($fetch_err) {
    # An error object of another class is the fetcher's own, and is handed
    # back as it is: clean would hand back a copy of it.
    my $own = Scalar::Util::blessed($fetch_err) && !$fetch_err->isa('VoxgigSolardemoError');
    return { 'ok' => 0, 'err' => $own ? $fetch_err : $utility->{clean}->($ctx, $fetch_err) };
  }

  if (!defined $fetched) {
    return {
      'ok' => 0,
      'err' => $ctx->make_error('direct_no_response', 'response: undefined'),
    };
  }

  if (Voxgig::Struct::ismap($fetched)) {
    my $status = VoxgigSolardemoHelpers::to_int(
      VoxgigSolardemoHelpers::gp($fetched, 'status'));
    my $headers = VoxgigSolardemoHelpers::gp($fetched, 'headers') || {};

    # No-body responses (204, 304) and explicit zero content-length must
    # skip JSON parsing - calling json() on an empty body errors.
    my $content_length = Voxgig::Struct::ismap($headers)
      ? $headers->{'content-length'} : undef;
    my $no_body = (204 == $status || 304 == $status
      || (defined $content_length && '0' eq "$content_length")) ? 1 : 0;

    my $json_data;
    my $body_err;
    unless ($no_body) {
      my $jf = VoxgigSolardemoHelpers::gp($fetched, 'json');
      if (ref $jf eq 'CODE') {
        # Non-JSON body - leave data undef, keep status/headers.
        $json_data = eval { $jf->() };
      }
      if (VoxgigSolardemoHelpers::gp($fetched, 'unreadable')) {
        my $reason = VoxgigSolardemoHelpers::gp($fetched, 'statusText');
        my $failed = ($status >= 200 && $status < 300) ? undef
          : $ctx->make_error('request_status',
            "request: $status: " . (defined $reason ? $reason : ''));
        $body_err = VoxgigSolardemoUtilities::unreadable_body($ctx, $status, $headers,
          VoxgigSolardemoHelpers::gp($fetched, 'body'), $fetchdef->{headers}, $failed);
      }
    }

    my $out = {
      'ok' => (!defined $body_err && $status >= 200 && $status < 300) ? 1 : 0,
      'status' => $status,
      'headers' => $headers,
      'data' => $json_data,
    };
    # Bytes are not text: decoding them would invent characters.
    my $text = $no_body ? '' : VoxgigSolardemoHelpers::gp($fetched, 'body');
    $out->{text} = $text
      if defined $text && !ref $text && !VoxgigSolardemoUtilities::is_binary_response(undef,
        VoxgigSolardemoUtilities::header_value($headers, 'content-type'));
    $out->{err} = $utility->{clean}->($ctx, $body_err) if defined $body_err;
    return $out;
  }

  return {
    'ok' => 0,
    'err' => $ctx->make_error('direct_invalid', 'invalid response type'),
  };
}

# Raw GraphQL access: the pressure valve that makes the generated surface's
# deliberate omissions (per-call selection sets, typed filter builders,
# batching, subscriptions) livable — the whole schema stays reachable.
#
# Thin wrapper over the same prepare/fetch path direct uses, with the one
# thing raw direct cannot do for GraphQL: a GraphQL failure rides HTTP 200 as
# a top-level `errors` array, so status alone would report a failed query as
# ok.
#
# NOTE: like direct, this bypasses the feature pipeline: no feature hook runs
# on this path.
sub graphql {
  my ($self, $query, $variables, $ctrl) = @_;

  return $self->_op_denied('graphql') unless $self->_op_allowed('graphql');

  my $res = $self->_raw_request({
    'method' => 'POST',
    'headers' => { 'content-type' => 'application/json' },
    'body' => {
      'query' => defined $query ? $query : '',
      'variables' => (ref $variables eq 'HASH') ? $variables : {},
    },
    'ctrl' => (ref $ctrl eq 'HASH') ? $ctrl : {},
  });

  return $res unless ref $res eq 'HASH';

  # Errors are read BEFORE any status check: a GraphQL parse or validation
  # failure comes back as HTTP 400 carrying the standard { errors: [...] }
  # body, and the raw path represents a non-2xx as ok:0 with no err — so
  # returning early on status would discard the server's own diagnostics,
  # which are the only useful part of that response.
  my $errors = VoxgigSolardemoHelpers::gpath($res, 'data.errors');

  if (ref $errors eq 'ARRAY' && 0 < scalar @$errors) {
    my $first = $errors->[0];
    my $msg = (ref $first eq 'HASH') ? $first->{'message'} : undef;
    $msg = 'graphql error' unless defined $msg && $msg ne '';
    $res->{'ok'} = 0;
    $res->{'err'} = "VoxgigSolardemoSDK: graphql: $msg";
    $res->{'graphql'} = $errors;
  }

  return $res;
}


# Canonical facade: $client->Moon->list / ->load({ 'id' => ... })
sub Moon {
  my ($self, $data) = @_;
  require(Cwd::abs_path("$DIR/../entity/moon_entity.pm"));
  return MoonEntity->new($self, $data);
}


# Canonical facade: $client->Planet->list / ->load({ 'id' => ... })
sub Planet {
  my ($self, $data) = @_;
  require(Cwd::abs_path("$DIR/../entity/planet_entity.pm"));
  return PlanetEntity->new($self, $data);
}



sub test {
  my ($class, $testopts, $sdkopts) = @_;
  $sdkopts = {} unless defined $sdkopts;
  $sdkopts = Voxgig::Struct::clone($sdkopts);
  $sdkopts = {} unless Voxgig::Struct::ismap($sdkopts);

  $testopts = {} unless defined $testopts;
  $testopts = Voxgig::Struct::clone($testopts);
  $testopts = {} unless Voxgig::Struct::ismap($testopts);
  $testopts->{active} = Voxgig::Struct::JTRUE();

  # Each test option goes where the model puts it.
  Voxgig::Struct::setpath($sdkopts, $VoxgigSolardemoOption::OPTION{feature}{path} . '.test', {});
  Voxgig::Struct::setpath($sdkopts, VoxgigSolardemoOption::feature_path('test', $_), $testopts->{$_})
    for sort keys %$testopts;

  my $sdk = $class->new($sdkopts);
  $sdk->{mode} = 'test';
  return $sdk;
}

1;
