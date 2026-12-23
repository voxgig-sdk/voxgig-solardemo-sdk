#!perl
# Moon entity test

use strict;
use warnings;
use Test::More;
use FindBin;
use lib "$FindBin::Bin/../lib";
use Cwd ();

use VoxgigSolardemoSDK;
require(Cwd::abs_path("$FindBin::Bin/runner.pm"));

# main.kit.test.live.strict is true (the default is true): a live
# request that fails, or a live test missing an input it needs,
# fails the test.
# An account with no record for a test to read skips it either way.
use constant LIVE_STRICT => 1;

{
  my $testsdk = VoxgigSolardemoSDK->test(undef, undef);
  my $ent = $testsdk->Moon(undef);
  ok(defined $ent, 'moon: create instance');
}

{
  my $client = VoxgigSolardemoSDK->test({ entity => { 'moon' => { f1 => { id => 'f1' }, f2 => { id => 'f2' } } } },
    undef);
  my $made;
  {
    my $ent = $client->Moon(undef);
    $made = $ent;
    Scalar::Util::weaken($made);
  }
  ok(!defined $made, 'moon: an entity the caller lets go is freed');

  my ($ran, @items);
  {
    my $ent = $client->Moon(undef);
    $ran = $ent;
    Scalar::Util::weaken($ran);
    my $out = eval { $ent->list({ 'planet_id' => 'route101' }, undef) };
    @items = ref $out eq 'ARRAY' ? @$out : ();
    Scalar::Util::weaken($_) for @items;
  }
  ok(!defined $ran, 'moon: an entity that ran list is freed');
  ok(!grep({ defined } @items), 'moon: each entity list made is freed');
}

SKIP: {
  skip('feature not present in this SDK: validate', 1)
    unless VoxgigSolardemoConfig::shared_config()->{feature}{validate};
  my $client = VoxgigSolardemoSDK->test(undef, VoxgigSolardemoTestRunner::at_path({ feature => { validate => { active => 1 } } }));
  my $err = eval { $client->Moon(undef)->list({ 'planet_id' => 1 }, undef); undef } // $@;
  is(ref $err ? $err->{code} : undef, 'validate_failed',
    'moon: an invalid request fails with validate_failed');
}

{
  my $client = VoxgigSolardemoSDK->test(undef, undef);
  my $dflt = VoxgigSolardemoSDK->test(undef, VoxgigSolardemoTestRunner::at_path({ 'params' => { 'planet_id' => 'route101' } }));
  for my $call ([$client->Moon({ 'planet_id' => 'route101' }), {}], [$client->Moon(undef), { 'planet_id' => 'route101' }],
    [$dflt->Moon(undef), {}]) {
    my ($ent, $data) = @$call;
    my $explain = {};
    is($ent->create($data, { explain => $explain }), $ent,
      'moon: create takes its route parameters from the entity, the data or the params option');
    my $url = $explain->{fetchdef}{url} // '';
    my @missing = grep { index($url, "$_") < 0 } values %{{ 'planet_id' => 'route101' }};
    ok(!@missing, 'moon: create reaches the route its parameters fill') or diag($url);
  }
}

{
  my $given = { 'planet_id' => 'route101' };
  my $url = (eval { VoxgigSolardemoSDK->test(undef, VoxgigSolardemoTestRunner::at_path({ 'params' => $given }))
    ->prepare({ 'path' => '/api/planet/{planet_id}/moon', 'method' => 'GET' }) } || {})->{url} // '';
  my @missing = grep { index($url, "$_") < 0 } values %$given;
  ok(!@missing, 'moon: direct() takes its route parameters from the params option')
    or diag("$url $@");
}

BASIC_FLOW: {
  my $setup = moon_basic_setup(undef);
  my $_live = $setup->{live} ? 1 : 0;
  # Per-op sdk-test-control.json skip.
  for my $_op (('create', 'list', 'update', 'load', 'remove')) {
    my ($_should_skip, $_reason) = VoxgigSolardemoTestRunner::is_control_skipped(
      'entityOp', "moon." . $_op, $_live ? 'live' : 'unit');
    if ($_should_skip) {
      note($_reason || 'skipped via sdk-test-control.json');
      pass('moon: basic flow skipped via sdk-test-control.json');
      last BASIC_FLOW;
    }
  }
  if ($setup->{live} && ($ENV{VOXGIG_GETONLY_GUARD} // '') eq 'TRUE') {
    note('LIVE STEP {"id":"moon.create.0","state":"excluded","attempted":false,"reason":"GET-only live run: needs POST /api/planet/{planet_id}/moon"}');
    note('LIVE STEP {"id":"moon.update.2","state":"excluded","attempted":false,"reason":"GET-only live run: needs PUT /api/planet/{planet_id}/moon/{moon_id}"}');
    note('LIVE STEP {"id":"moon.remove.4","state":"excluded","attempted":false,"reason":"GET-only live run: needs DELETE /api/planet/{planet_id}/moon/{moon_id}"}');
    note('LIVE STEP {"id":"moon.list.5","state":"excluded","attempted":false,"reason":"GET-only live run: checks a removal this run does not make"}');
  if ($setup->{live}) {
    my @missing = grep { $setup->{synthetic_only} || !defined $setup->{idmap}{$_} } ('planet01');
    if (@missing) {
      VoxgigSolardemoTestRunner::live_miss(LIVE_STRICT, 'moon: basic flow', 'Live entity test blocked: needs ' . join(', ', @missing) . ' via VOXGIG_SOLARDEMO_TEST_MOON_ENTID');
      last BASIC_FLOW;
    }
  }
  my $client = $setup->{client};
  if ($setup->{live}) {
    my $live_id = $setup->{synthetic_only} ? undef : $setup->{idmap}{'moon01'};
    VoxgigSolardemoTestRunner::live_pace();
    VoxgigSolardemoTestRunner::live_existing($setup, LIVE_STRICT, 'moon: basic flow', 'moon',
      sub { $client->Moon(undef)->list({'planet_id' => $setup->{idmap}{'planet01'}}, undef) }, 'id', $live_id)
      or last BASIC_FLOW;
  }
  my %V;

  # Bootstrap entity data from existing test data.
  $V{moon_ref01_data_raw} = Voxgig::Struct::items(VoxgigSolardemoHelpers::to_map(
    VoxgigSolardemoHelpers::gpath($setup->{data}, 'existing.moon')));
  $V{moon_ref01_data} = undef;
  if (@{ $V{moon_ref01_data_raw} || [] }) {
    $V{moon_ref01_data} = VoxgigSolardemoHelpers::to_map($V{moon_ref01_data_raw}[0][1]);
  }

  VoxgigSolardemoTestRunner::live_pace() if $setup->{live};
  # LIST
  $V{moon_ref01_ent} = $client->Moon(undef);
  $V{moon_ref01_match} = {
    'planet_id' => $setup->{idmap}{'planet01'},
  };

  $V{moon_ref01_list_result} = $V{moon_ref01_ent}->list($V{moon_ref01_match}, undef);
  ok(Voxgig::Struct::islist($V{moon_ref01_list_result}), 'moon list: is array');

  VoxgigSolardemoTestRunner::live_pace() if $setup->{live};
  # LOAD
  $V{moon_ref01_match_dt0} = {
    'id' => $V{moon_ref01_data}{id},
  };
  $V{moon_ref01_match_dt0}{'planet_id'} = (defined $V{moon_ref01_data}{'planet_id'} && !ref $V{moon_ref01_data}{'planet_id'}) ? $V{moon_ref01_data}{'planet_id'} : ($setup->{idmap}{'planet_id'} // $setup->{idmap}{'planet01'});
  $V{moon_ref01_data_dt0_loaded} = $V{moon_ref01_ent}->load($V{moon_ref01_match_dt0}, undef);
  $V{moon_ref01_data_dt0_load_result} = VoxgigSolardemoHelpers::to_map(ref($V{moon_ref01_data_dt0_loaded}) && $V{moon_ref01_data_dt0_loaded}->can('data_get') ? $V{moon_ref01_data_dt0_loaded}->data_get : $V{moon_ref01_data_dt0_loaded});
  ok(defined $V{moon_ref01_data_dt0_load_result}, 'moon load: data');
  is($V{moon_ref01_data_dt0_load_result}{id}, $V{moon_ref01_data}{id}, 'moon load: id');

    last BASIC_FLOW;
  }

  if ($setup->{live}) {
    my @missing = grep { $setup->{synthetic_only} || !defined $setup->{idmap}{$_} } ('planet01');
    if (@missing) {
      VoxgigSolardemoTestRunner::live_miss(LIVE_STRICT, 'moon: basic flow', 'Live entity test blocked: needs ' . join(', ', @missing) . ' via VOXGIG_SOLARDEMO_TEST_MOON_ENTID');
      last BASIC_FLOW;
    }
  }
  my $client = $setup->{client};
  my %V;

  VoxgigSolardemoTestRunner::live_pace() if $setup->{live};
  # CREATE
  $V{moon_ref01_ent} = $client->Moon(undef);
  $V{moon_ref01_data} = VoxgigSolardemoHelpers::to_map(VoxgigSolardemoHelpers::gp(
    VoxgigSolardemoHelpers::gpath($setup->{data}, 'new.moon'), 'moon_ref01'));
  $V{moon_ref01_data}{'planet_id'} = $setup->{idmap}{'planet01'};

  $V{moon_ref01_data_result} = $V{moon_ref01_ent}->create($V{moon_ref01_data}, undef);
  $V{moon_ref01_data} = VoxgigSolardemoHelpers::to_map(ref($V{moon_ref01_data_result}) && $V{moon_ref01_data_result}->can('data_get') ? $V{moon_ref01_data_result}->data_get : $V{moon_ref01_data_result});
  ok(defined $V{moon_ref01_data}, 'moon create: data');
  ok(defined $V{moon_ref01_data}{id}, 'moon create: id');

  VoxgigSolardemoTestRunner::live_pace() if $setup->{live};
  # LIST
  $V{moon_ref01_match} = {
    'planet_id' => $setup->{idmap}{'planet01'},
  };

  $V{moon_ref01_list_result} = $V{moon_ref01_ent}->list($V{moon_ref01_match}, undef);
  ok(Voxgig::Struct::islist($V{moon_ref01_list_result}), 'moon list: is array');

  $V{found_item} = Voxgig::Struct::select(
    VoxgigSolardemoTestRunner::entity_list_to_data($V{moon_ref01_list_result}),
    { 'id' => $V{moon_ref01_data}{id} });
  ok(!Voxgig::Struct::isempty($V{found_item}), 'moon list: item exists');

  VoxgigSolardemoTestRunner::live_pace() if $setup->{live};
  # UPDATE
  $V{moon_ref01_data_up0_up} = {
    'id' => $V{moon_ref01_data}{id},
    'planet_id' => $setup->{idmap}{'planet_id'},
  };

  $V{moon_ref01_markdef_up0_name} = 'kind';
  $V{moon_ref01_markdef_up0_value} = 'Mark01-moon_ref01_' . $setup->{now};
  $V{moon_ref01_data_up0_up}{ $V{moon_ref01_markdef_up0_name} } = $V{moon_ref01_markdef_up0_value};

  $V{moon_ref01_resdata_up0_result} = $V{moon_ref01_ent}->update($V{moon_ref01_data_up0_up}, undef);
  $V{moon_ref01_resdata_up0} = VoxgigSolardemoHelpers::to_map(ref($V{moon_ref01_resdata_up0_result}) && $V{moon_ref01_resdata_up0_result}->can('data_get') ? $V{moon_ref01_resdata_up0_result}->data_get : $V{moon_ref01_resdata_up0_result});
  ok(defined $V{moon_ref01_resdata_up0}, 'moon update: data');
  is($V{moon_ref01_resdata_up0}{id}, $V{moon_ref01_data_up0_up}{id}, 'moon update: id');
  is($V{moon_ref01_resdata_up0}{ $V{moon_ref01_markdef_up0_name} }, $V{moon_ref01_markdef_up0_value}, 'moon update: mark');

  VoxgigSolardemoTestRunner::live_pace() if $setup->{live};
  # LOAD
  $V{moon_ref01_match_dt0} = {
    'id' => $V{moon_ref01_data}{id},
  };
  $V{moon_ref01_match_dt0}{'planet_id'} = (defined $V{moon_ref01_data}{'planet_id'} && !ref $V{moon_ref01_data}{'planet_id'}) ? $V{moon_ref01_data}{'planet_id'} : ($setup->{idmap}{'planet_id'} // $setup->{idmap}{'planet01'});
  $V{moon_ref01_data_dt0_loaded} = $V{moon_ref01_ent}->load($V{moon_ref01_match_dt0}, undef);
  $V{moon_ref01_data_dt0_load_result} = VoxgigSolardemoHelpers::to_map(ref($V{moon_ref01_data_dt0_loaded}) && $V{moon_ref01_data_dt0_loaded}->can('data_get') ? $V{moon_ref01_data_dt0_loaded}->data_get : $V{moon_ref01_data_dt0_loaded});
  ok(defined $V{moon_ref01_data_dt0_load_result}, 'moon load: data');
  is($V{moon_ref01_data_dt0_load_result}{id}, $V{moon_ref01_data}{id}, 'moon load: id');

  VoxgigSolardemoTestRunner::live_pace() if $setup->{live};
  # REMOVE
  $V{moon_ref01_match_rm0} = {
    'id' => $V{moon_ref01_data}{id},
  };
  $V{moon_ref01_match_rm0}{'planet_id'} = $setup->{idmap}{'planet_id'} // $setup->{idmap}{'planet01'};
  if (!$setup->{live}) {
    is(VoxgigSolardemoHelpers::to_map($V{moon_ref01_ent}->load($V{moon_ref01_match_rm0}, undef)->data_get)->{id}, $V{moon_ref01_data}{id}, 'moon remove: the record loads before');
  }
  $V{moon_ref01_ent}->remove($V{moon_ref01_match_rm0}, undef);
  pass('moon remove: completed');
  if (!$setup->{live}) {
    eval { $V{moon_ref01_ent}->load($V{moon_ref01_match_rm0}, undef); 1 };
    ok(Scalar::Util::blessed($@) && $@->can('not_found') && $@->not_found, 'moon remove: the removed record must not load');
  }

  VoxgigSolardemoTestRunner::live_pace() if $setup->{live};
  # LIST
  $V{moon_ref01_match_rt0} = {
    'planet_id' => $setup->{idmap}{'planet01'},
  };

  $V{moon_ref01_list_rt0_result} = $V{moon_ref01_ent}->list($V{moon_ref01_match_rt0}, undef);
  ok(Voxgig::Struct::islist($V{moon_ref01_list_rt0_result}), 'moon list: is array');

  $V{not_found_item} = Voxgig::Struct::select(
    VoxgigSolardemoTestRunner::entity_list_to_data($V{moon_ref01_list_rt0_result}),
    { 'id' => $V{moon_ref01_data}{id} });
  ok(Voxgig::Struct::isempty($V{not_found_item}), 'moon list: item not exists');

}

sub moon_basic_setup {
  my ($extra) = @_;
  VoxgigSolardemoTestRunner::load_env_local();

  my $entity_data_file = Cwd::abs_path(
    "$FindBin::Bin/../../.sdk/test/entity/moon/MoonTestData.json");
  my $entity_data = do {
    open my $fh, '<:raw', $entity_data_file or die "Cannot open $entity_data_file: $!";
    local $/;
    Voxgig::Struct::parse_json(<$fh>);
  };

  my $options = {};
  $options->{entity} = $entity_data->{existing};

  my $client = VoxgigSolardemoSDK->test($options, VoxgigSolardemoTestRunner::at_path($extra));

  # Generate idmap via transform.
  my $idmap = Voxgig::Struct::transform(
    ['moon01', 'moon02', 'moon03', 'planet01', 'planet02', 'planet03'],
    {
      '`$PACK`' => ['', {
        '`$KEY`' => '`$COPY`',
        '`$VAL`' => ['`$FORMAT`', 'upper', '`$COPY`'],
      }],
    }
  );

  # Whether *_ENTID supplied the idmap, read before env_override consumes
  # it: without it, the ids a live flow binds are the fixture's synthetic ones.
  my $entid_env_raw = $ENV{'VOXGIG_SOLARDEMO_TEST_MOON_ENTID'};
  my $idmap_overridden = (defined $entid_env_raw && $entid_env_raw =~ /^\s*\{/) ? 1 : 0;

  my $env = VoxgigSolardemoTestRunner::env_override({
    'VOXGIG_SOLARDEMO_TEST_MOON_ENTID' => $idmap,
    'VOXGIG_SOLARDEMO_TEST_LIVE' => 'FALSE',
    'VOXGIG_SOLARDEMO_TEST_EXPLAIN' => 'FALSE',
  });

  my $idmap_resolved = VoxgigSolardemoHelpers::to_map($env->{'VOXGIG_SOLARDEMO_TEST_MOON_ENTID'});
  if (!defined $idmap_resolved) {
    $idmap_resolved = VoxgigSolardemoHelpers::to_map($idmap);
  }
  if (!defined $idmap_resolved->{'planet_id'}) {
    $idmap_resolved->{'planet_id'} = $idmap_resolved->{'planet01'};
  }

  if ((($env->{'VOXGIG_SOLARDEMO_TEST_LIVE'}) || '') eq 'TRUE') {
    my $merged_opts = Voxgig::Struct::merge([
      # FIRST, so the generated fields below win: sdk-test-control.json's
      # test.client.options adds to the live client, it does not redirect it.
      VoxgigSolardemoTestRunner::live_client_options(),
      {
      },
      (Voxgig::Struct::ismap($extra) ? $extra : {}),
    ]);
    $client = VoxgigSolardemoSDK->new(VoxgigSolardemoTestRunner::at_path(VoxgigSolardemoHelpers::to_map($merged_opts)));
  }

  my $live = ((($env->{'VOXGIG_SOLARDEMO_TEST_LIVE'}) || '') eq 'TRUE') ? 1 : 0;
  return {
    'client' => $client,
    'data' => $entity_data,
    'idmap' => $idmap_resolved,
    'env' => $env,
    'explain' => ((($env->{'VOXGIG_SOLARDEMO_TEST_EXPLAIN'}) || '') eq 'TRUE') ? 1 : 0,
    'live' => $live,
    'synthetic_only' => ($live && !$idmap_overridden) ? 1 : 0,
    'now' => VoxgigSolardemoHelpers::now_ms(),
  };
}

done_testing();
