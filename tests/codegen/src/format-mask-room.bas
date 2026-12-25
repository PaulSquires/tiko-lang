'' FORMAT with masks and numbers whose text is longer than the first pass counted.
#include "string.bi"
function Many( byref s as string, byval n as integer ) as string
    dim as string r
    for i as integer = 1 to n
        r &= s
    next
    return r
end function
dim as string r
dim as double morning = 0.375
r = format( morning, Many( "h am/pm ", 2000 ) )
print len( r ); " "; left( r, 10 ); " "; right( r, 5 )
r = format( morning, Many( "h a/p ", 2000 ) )
print len( r ); " "; left( r, 8 )
r = format( morning, "h:mm am/pm" )
print r
r = format( 1e300, "#,##0" )
print len( r ); " "; left( r, 6 ); " "; right( r, 4 )
r = format( -1e60, "#,##0.00" )
print len( r ); " "; right( r, 7 )
print format( 1234567.891, "#,##0.00" ); " "; format( 12, "0,000,000" ); " "; format( 0.5, "0%" )
print format( 1e300 * 1e300, "0%" )
