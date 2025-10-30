package BookingUpForBeauty;

use v5.40;            # enables signatures etc.
use strict;
use warnings;

# Export only the public API the tests import:
use Exporter 'import';
our @EXPORT_OK = qw(
    appointment_has_passed
    is_afternoon_appointment
    describe_appointment
);

# Use core Time::Piece and import localtime() so it returns a Time::Piece object.
use Time::Piece qw(localtime);

# ISO 8601 (no timezone) format used by the exercise.
my $STRPTIME_FORMAT = '%Y-%m-%dT%H:%M:%S';

# ── PRIVATE: parse ISO 8601 local datetime into a Time::Piece object ─────────
sub _parse_datetime ($date_string) {
    return Time::Piece->strptime($date_string, $STRPTIME_FORMAT);
}

# ── 1) Has the appointment passed? (strictly earlier than now) ───────────────
sub appointment_has_passed ($date_string) {
    my $t   = _parse_datetime($date_string);
    my $now = localtime;                # Time::Piece object (local time)
    return $t < $now ? 1 : 0;          # Time::Piece has overloaded comparisons
}

# ── 2) Is the appointment in the afternoon? 12:00 ≤ t < 18:00 ───────────────
sub is_afternoon_appointment ($date_string) {
    my $t = _parse_datetime($date_string);
    my $h = $t->hour;                   # 0..23
    return ($h >= 12 && $h < 18) ? 1 : 0;
}

# ── 3) Describe the appointment: "You have an appointment on MM/DD/YYYY H:MM AM|PM" ──
sub describe_appointment ($date_string) {
    my $t = _parse_datetime($date_string);

    my ($mon, $mday, $year) = ($t->mon,  $t->mday, $t->year);
    my ($h24, $min)         = ($t->hour, $t->min);

    my $ampm = $h24 < 12 ? 'AM' : 'PM';
    my $h12  = $h24 % 12;
       $h12  = 12 if $h12 == 0;        # 00:xx → 12 AM; 12:xx → 12 PM

    return sprintf 'You have an appointment on %02d/%02d/%04d %d:%02d %s',
        $mon, $mday, $year, $h12, $min, $ampm;
}

1;