package Accumulate;

use v5.40;                 # enables signatures, modern defaults
use strict;
use warnings;

use Exporter qw(import);
our @EXPORT_OK = qw(accumulate);

# accumulate($list, $func)
#  - $list:  arrayref (e.g., [1,2,3])
#  - $func:  coderef to apply to each element (e.g., sub ($x) { $x*$x })
# Returns:
#  - arrayref with the transformed values (new array; input is not mutated)
#
# Constraints:
#  - Do NOT use map/collect; implement via a basic loop.
#
sub accumulate ($list, $func) {
    # (Optional) light sanity checks—usually not needed for tests
    # die "accumulate: first arg must be an arrayref" unless ref($list) eq 'ARRAY';
    # die "accumulate: second arg must be a coderef" unless ref($func) eq 'CODE';

    my @out;
    # Use a simple loop; enforce scalar context on the coderef result.
    for my $elem (@$list) {
        my $result = $func->($elem);   # scalar context
        push @out, $result;
    }
    return \@out;
}

1;