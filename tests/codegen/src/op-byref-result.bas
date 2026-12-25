'' A user operator returning BYREF: its result is read through, and is a place to write and to pass on.
type Pt : as int32 a, b : end type
type Vec
    dim as int32 n
    dim as float64 d
    dim as string s
    dim as Pt p
    declare operator cast( ) byref as Pt
end type
operator Vec.cast( ) byref as Pt : return p : end operator
operator abs( byref v as Vec ) byref as int32 : return v.n : end operator
operator fix( byref v as Vec ) byref as float64 : return v.d : end operator
operator not( byref v as Vec ) byref as string : return v.s : end operator
operator sgn( byref v as Vec ) byref as Pt : return v.p : end operator
operator frac( byref v as Vec ) as Pt : return v.p : end operator
operator -( byref v as Vec ) byref as int32 : return v.n : end operator
operator *( byref v as Vec ) byref as Pt : return v.p : end operator
operator +( byref v as Vec, byref w as Vec ) byref as int32 : return w.n : end operator
operator &( byref v as Vec, byref w as Vec ) byref as string : return w.s : end operator
operator len( byref v as Vec ) byref as int32 : return v.n : end operator

sub bump( byref x as int32 ) : x += 1 : end sub
sub bang( byref x as string ) : x &= "!" : end sub
sub move1( byref x as Pt ) : x.a += 1 : end sub

dim as Vec u, v
v.n = 7 : v.d = 2.5 : v.s = "abc" : v.p.a = 40
print abs( v ); fix( v ); -v; len( v ); u + v
print not v; " "; u & v; " "; len( not v )
print ( sgn( v ) ).a; ( *v ).a; len( sgn( v ) ); len( frac( v ) )
bump( abs( v ) ) : print v.n
bump( -v ) : print v.n
bump( u + v ) : print v.n
bang( not v ) : print v.s
bang( u & v ) : print v.s
bang( ( v.s ) ) : print v.s
move1( sgn( v ) ) : print v.p.a
move1( cast( Pt, v ) ) : print v.p.a
cast( Pt, v ).a = 66 : print v.p.a
with cast( Pt, v ) : .a = 8 : end with : print v.p.a
*@abs( v ) = 90 : print v.n
dim byref as int32 rf = ( u + v ) : rf = 91 : print v.n
dim as const int32 k = -4 : print abs( k )
