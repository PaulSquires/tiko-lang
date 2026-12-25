type B : x as long : t as string : a( 3 ) as short : p as short ptr : end type
type D extends B : y as byte : declare sub m( ) : end type
type F extends D : x as double : w as short : end type
dim shared t as byte
sub D.m( )
    dim n as typeof( x ), o as typeof( t ), q as typeof( base.p ), r as typeof( D.t )
    print sizeof( n ); sizeof( o ); sizeof( q ); sizeof( r )
end sub
sub g( n as typeof( D.x ) ) : print n : end sub
dim a as typeof( D.x ), c as typeof( F.t ), e as typeof( F.y ), h as typeof( F.x ), i as typeof( D.a ), d1 as D, j as typeof( d1.p )
print sizeof( a ); sizeof( c ); sizeof( e ); sizeof( h ); sizeof( i ); sizeof( j )
d1.m( ) : g( 4 )
#if typeof( D.x ) = typeof( long )
print "long"
#endif
#if typeof( F.t ) = string
print "string"
#endif
#if typeof( F.x ) = typeof( double )
print "double"
#endif
