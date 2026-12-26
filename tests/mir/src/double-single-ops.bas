'' A DOUBLE BESIDE A SINGLE is worked as a double, on either side of every operator. fbc 1.10.1 and
'' 1.20 print the same. tiko narrowed a double on the LEFT to a single.
dim d as double = 16777217, s as single = 16777216, l as long = 16777217, u as ulong = 4000000001
print str( d + s ); " "; str( s + d ); " "; str( d - s ); " "; str( s - d )
print str( d * s ); " "; str( s * d ); " "; str( d / s = 1 ); " "; str( s / d = 1 )
print d > s; s < d; d = s; s = d; d <> s; d <= s; s >= d
print str( d ^ 1.0f ); " "; str( iif( 1, d, s ) ); " "; str( iif( 0, s, d ) )
print d mod s; s mod d; d \ s; s \ d; d and s; d or s; d xor s; d shl 1.0f
d += s : print str( d ) : d -= s : print str( d ) : d *= s : print str( d ) : d /= s : print str( d )
if d = s then print "eq" else print "ne"
select case d
case s : print "eq"
case is > s : print "gt"
case else : print "else"
end select
for x as double = d to s + 2.0 step 1.0f : print str( x ); " "; : next
print
const c as double = 16777217 : print str( c + s ); " "; str( c - 16777216.0f ); " "; c = s
type R : f as single : g as double : end type
dim q as R = ( 16777216, 16777217 ), a( 1 ) as double = { 16777217, 1 }, b( 1 ) as single = { 16777216, 1 }
print str( q.g - q.f ); " "; str( q.f - q.g ); " "; str( a( 0 ) - b( 0 ) ); " "; a( 0 ) = b( 0 )
function fdb( ) as double : return 16777217 : end function
function fsg( byref x as single ) as single : return x : end function
print str( fdb( ) - fsg( s ) ); " "; fdb( ) = fsg( s )
'' With an integer: '/' is a double's, '\' and 'mod' integers', the rest a single's.
print l / s = 1; s / l = 1; l \ s; l mod s; u \ s; str( l + s ); " "; str( l - s ); l = s
'' 'imp' and 'eqv' over two widths are the wider one's.
dim by as byte = 5, ui as uinteger = 1, us as ushort = 7
print by imp ui; ui imp l; by eqv ui; us imp by
'' ...and while compiling.
const f1 = 16777216.0f, i1 = 16777217, d1 = 16777217.0
const k1 = i1 = f1, k2 = f1 < i1, k3 = d1 = f1, k4 = (f1) >= i1, k5 = d1 - f1, k6 = f1 <> d1
print k1; k2; k3; k4; k5; k6
