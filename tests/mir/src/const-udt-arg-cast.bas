'' A RECORD CAST TO H FOR A 'byval as const H' PARAMETER. fbc 1.10.1 and 1.20 print the same; TKO0994 here.
type H : n as long : end type
type V : n as long : declare operator cast( ) as H : end type
operator V.cast( ) as H : dim r as H : r.n = n : return r : end operator
type N : n as long : declare constructor( ) : declare constructor( byval x as long ) : end type
constructor N( ) : end constructor
constructor N( byval x as long ) : this.n = x * 10 : end constructor
sub s3 overload( byval h_ as const H ) : print "H"; h_.n : end sub
sub s3( byref s as string ) : print "s" : end sub
sub s4( byval h_ as const H, byval k as long ) : print "H4"; h_.n; k : end sub
sub s5( byref h_ as const H ) : print "H5"; h_.n : end sub
sub s6( byval n_ as const N ) : print "N"; n_.n : end sub
type C : k as long : declare sub m( byval h_ as const H ) : declare constructor( byval h_ as const H ) : end type
sub C.m( byval h_ as const H ) : print "m"; h_.n : end sub
constructor C( byval h_ as const H ) : k = h_.n : end constructor
function fv( ) as V : dim r as V : r.n = 8 : return r : end function
dim v_ as V : v_.n = 7
dim h_ as H : h_.n = 6
s3 v_ : s3 h_ : s3 fv( ) : s4 v_, 1 : s5 v_ : s6 4
dim c_ as C = C( v_ ) : print c_.k : c_.m v_ : c_.m h_
dim sp as sub( byval as const H, byval as long ) = @s4 : sp( v_, 2 )
