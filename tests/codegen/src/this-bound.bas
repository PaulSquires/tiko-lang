'' 'this' IS ITS OBJECT WHERE A NUMBER IS READ: the bounds of dim and redim took the pointer.
type Box
    n as long
    declare operator cast( ) as long
    declare sub go( )
end type
operator Box.cast( ) as long : return n : end operator
sub Box.go( )
    redim a( this ) as long
    print lbound( a ); ubound( a )
    redim a( 1 to this ) as long
    a( 1 ) = 7
    redim preserve a( 1 to this + 1 ) as long
    print lbound( a ); ubound( a ); a( 1 )
    redim preserve a( 1 to this ) as long
    print ubound( a ); a( 1 )
    redim b( this to 9, 0 to this ) as long
    print lbound( b ); ubound( b, 2 )
    dim c( this to 9 ) as long
    print lbound( c ); ubound( c )
    print space( this ); "|"; string( this, "x" ); "|"; mid( "abcdef", this ); "|"; left( "abcdef", this )
    print chr( this + 62 ); abs( this ); sgn( this ); sqr( this + 1 )
    print bitset( 0, this ); peek( long, @this )
    for i as long = this to this + 1 : print i; : next
    print
end sub
dim q as Box : q.n = 3
q.go( )
