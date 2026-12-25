'' A user 'operator abs' and its like reached through the operand's cast to the operator's type.
type V : n as long : end type
type W : n as long : declare operator cast( ) as V : end type
operator W.cast( ) as V : dim r as V : r.n = n : return r : end operator
type D : n as double : declare operator cast( ) as V : declare operator cast( ) as double : end type
operator D.cast( ) as V : dim r as V : r.n = n : return r : end operator
operator D.cast( ) as double : return n : end operator
#macro mk( nm, b )
operator nm( byref a as V ) as long : return b + a.n : end operator
#endmacro
mk( abs, 1000 )
mk( sgn, 2000 )
mk( fix, 3000 )
mk( frac, 4000 )
mk( int, 5000 )
mk( exp, 6000 )
mk( log, 7000 )
mk( sin, 8000 )
mk( asin, 9000 )
mk( cos, 10000 )
mk( acos, 11000 )
mk( tan, 12000 )
mk( atn, 13000 )
mk( -, 14000 )
mk( not, 15000 )
mk( +, 16000 )
dim v1 as V, w1 as W, d1 as D
v1.n = 4 : w1.n = 8 : d1.n = 9
print abs( v1 ); sgn( v1 ); -v1
print abs( w1 ); sgn( w1 ); fix( w1 ); frac( w1 ); int( w1 ); exp( w1 ); log( w1 )
print sin( w1 ); asin( w1 ); cos( w1 ); acos( w1 ); tan( w1 ); atn( w1 )
print -w1; not w1; +w1
print abs( d1 ); sgn( d1 ); int( d1 ); -d1
print abs( -5 ); int( 2.5 )
