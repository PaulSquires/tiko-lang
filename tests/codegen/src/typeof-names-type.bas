type p : a as longint : b as longint : end type
dim p as byte
dim q as typeof( p )
print sizeof( q ); sizeof( typeof( p ) ); sizeof( typeof( (p) ) )
#if typeof( p ) = typeof( byte )
print "byte"
#else
print "type"
#endif
dim as typeof( p ) ptr pp
print sizeof( *pp )
type R : p as short : end type
dim r1 as R
print sizeof( typeof( r1.p ) )
scope
    dim s as string, W as integer
    type W : c( 9 ) as byte : end type
    dim w2 as typeof( W )
    print sizeof( w2 )
end scope
sub one( byval p as byte )
    dim x as typeof( p )
    print sizeof( x )
end sub
one( 1 )
type U : a as long : end type
dim u as U
print sizeof( typeof( u ) )
