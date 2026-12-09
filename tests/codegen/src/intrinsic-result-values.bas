const cl = -3
dim u as uinteger = 18446744073709551615ull, ul as ulongint = 9223372036854775808ull
dim l as long = -5, d as double = -2.5
print abs( u ); " "; abs( ul ); " "; int( u ); " "; fix( ul )
var a = sgn( d ) : print a; " "; sizeof( a ); " "; sgn( d ) / 2
print hex( sgn( l ) ); " "; hex( sgn( d ), 11 ); " "; hex( sgn( cl ) )
