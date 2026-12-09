'' fbc #356: crt/time.bi's _timezone, _daylight and _tzname -- crt-tz-globals-run.test.
#include once "crt/time.bi"
_tzset( )
print "[" & (_timezone mod 60 = 0) & "]"
print "[" & ((_daylight = 0) orelse (_daylight = 1)) & "]"
print "[" & (len( *_tzname[0] ) > 0) & "]"
print "[" & (_timezone = *__timezone( )) & "]"
