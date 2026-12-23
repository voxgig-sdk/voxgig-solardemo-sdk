#!perl
# VoxgigSolardemo SDK: the shared config after test-mode operations.
#
# Every client reads one config, so an operation that writes into it changes
# what each client after it reads. This file calls each operation at each
# endpoint, with every path and query parameter given, then compares.

use strict;
use warnings;
use Test::More;
use FindBin;
use lib "$FindBin::Bin/../lib";
use Scalar::Util;

use VoxgigSolardemoSDK;

my $client = VoxgigSolardemoSDK->test(undef, undef);

my %accessor;
{
  no strict 'refs';
  for my $sym (sort keys %{'VoxgigSolardemoSDK::'}) {
    next unless $sym =~ /^[A-Z]/ && defined &{"VoxgigSolardemoSDK::$sym"};
    my $ent = eval { $client->$sym() };
    next unless Scalar::Util::blessed($ent) && $ent->can('get_name');
    $accessor{ $ent->get_name } = $sym;
  }
}

my $built = VoxgigSolardemoConfig::make_config();
plan skip_all => 'this SDK has no entity' unless %{ $built->{entity} || {} };
my $calls = 0;
for my $entname (sort keys %{ $built->{entity} || {} }) {
  my $sym = $accessor{$entname} or next;
  my $ops = $built->{entity}{$entname}{op} || {};
  for my $opname (sort keys %$ops) {
    my $ent = $client->$sym();
    next unless $ent->can($opname);
    for my $point (@{ $ops->{$opname}{points} || [] }) {
      my %args = map { $_->{name} => 'p1' }
        map { @{ $point->{args}{$_} || [] } } 'params', 'query';
      eval { $ent->$opname({%args}) };
      $calls++;
    }
  }
}

ok($calls > 0, "called $calls endpoint(s)");
is_deeply(VoxgigSolardemoConfig::shared_config(), VoxgigSolardemoConfig::make_config(),
  'test-mode operations leave the config every client shares as built');

done_testing();
