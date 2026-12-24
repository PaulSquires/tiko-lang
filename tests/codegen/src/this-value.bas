'' 'this' GIVEN TO A CONSTRUCTOR IS THE OBJECT, however the constructor is reached.
type T
    v as long
    declare constructor( )
    declare constructor( byref r as const T )
    declare constructor( byval n as long )
    declare destructor( )
    declare sub go( )
    declare function copy_( ) as T
end type
type H
    x as long
    declare constructor( )
    declare constructor( byref r as const T )
    declare constructor( byref r as const T, byval k as long )
end type
type U
    v as long
    declare operator cast( ) as long
    declare sub go( )
end type
type N
    n as long
    declare constructor( byval k as long )
end type
constructor T( ) : end constructor
constructor T( byref r as const T ) : v = r.v + 1 : end constructor
constructor T( byval n as long ) : v = n : end constructor
destructor T( ) : end destructor
constructor H( ) : end constructor
constructor H( byref r as const T ) : x = r.v : end constructor
constructor H( byref r as const T, byval k as long ) : x = r.v * k : end constructor
constructor N( byval k as long ) : n = k : end constructor
operator U.cast( ) as long : return v : end operator
function T.copy_( ) as T : return this : end function
sub T.go( )
    dim as T a = this : print "dim"; a.v
    dim as T b = T( this ) : print "call"; b.v
    dim as T c = type<T>( this ) : print "type"; c.v
    dim as T ptr p = new T( this ) : print "new"; p->v : delete p
    dim as H h1 = this : print "H"; h1.x
    dim as H h2 = H( this, 3 ) : print "H3"; h2.x
    dim as H h3( 0 to 1 ) = { this, H( this, 2 ) } : print "arr"; h3( 0 ).x; h3( 1 ).x
    print "tmp"; T( this ).v; H( this ).x
    print "ret"; copy_( ).v
end sub
sub U.go( )
    dim as N ptr p = new N( this ) : print "newcast"; p->n : delete p
end sub
dim as T t1 : t1.v = 5 : t1.go( )
dim as U u1 : u1.v = 9 : u1.go( )
