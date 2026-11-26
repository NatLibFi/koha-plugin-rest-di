package Koha::Plugin::Fi::KohaSuomi::DI::Koha::Circulation;

# Copyright 2026 University of Helsinki (The National Library Of Finland)
#
# This file is part of Koha
#
# Koha is free software; you can redistribute it and/or modify it
# under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 3 of the License, or
# (at your option) any later version.
#
# Koha is distributed in the hope that it will be useful, but
# WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with Koha; if not, see <http://www.gnu.org/licenses>.

use Modern::Perl;

use C4::Circulation ();
use Exporter qw(import);

our @EXPORT_OK = qw(circ_control_library);

sub circ_control_library {
    my ($item, $patron) = @_;

    # Koha 26.11 moved branch selection to Koha::Policy::Circulation (Bug 42385).
    if (my $legacy = C4::Circulation->can('_GetCircControlBranch')) {
        return $legacy->($item, $patron);
    }

    require Koha::Policy::Circulation;
    return Koha::Policy::Circulation->circ_control_library($item, $patron);
}

1;
