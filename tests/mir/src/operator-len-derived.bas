'' 'len' of an object is the 'operator len' of its type, or of the nearest type it extends.
type B : n as long : z as zstring * 9 : end type
declare operator len( byref x as const B ) as integer
type D extends B : m as long : end type
type O extends object : n as long : end type
type P extends O : k as long : end type
operator len( byref x as const B ) as integer : return x.n : end operator
operator len( byref x as O ) as integer : return x.n + 1 : end operator
dim as D d1, a( 1 ) : d1.n = 5 : a( 1 ).n = 6
print len( d1 ); len( a( 1 ) ); len( d1 ) * 2; sizeof( d1 ); len( D )
dim as P p1 : p1.n = 9 : print len( p1 )
dim as const D cd = d1 : print len( cd )
sub s( byref x as D ) : print len( x ) : end sub : s d1
function f( ) as D : dim as D r : r.n = 4 : return r : end function
print len( f( ) )
type X extends zstring : z as zstring * 9 : declare operator cast( ) byref as zstring : end type
operator X.cast( ) byref as zstring : return z : end operator
dim as X x1 : x1.z = "abc" : print len( x1 )
