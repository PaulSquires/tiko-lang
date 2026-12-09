#import "std/containers"
'' 'typeof( v )' OVER A 'var' v AS AN ARRAY'S ELEMENT, and as a generic's type argument (discussion #9
'' bug 1). The array lost its bounds -- 'arr' was one value, 'arr( 1 )' TKO0994, ubound TKO1023, redim
'' TKO0695 -- and 'Array( of typeof( v ) )' was never instantiated. The array half prints what
'' fbc-modern 1.20 prints for it; fbc has no generics.
type Thing
    n as integer
end type
function MakeThing( ) as Thing
    dim as Thing t : t.n = 3 : return t
end function
var first = 3
dim as typeof( first ) arr( 0 to 1 )
arr( 1 ) = 5
print arr( 1 ); ubound( arr ); lbound( arr )
dim arr2( 0 to 2 ) as typeof( first )
arr2( 2 ) = 7 : print arr2( 2 ); ubound( arr2 )
dim as typeof( first ) dyn( any )
redim dyn( 0 to 3 )
dyn( 3 ) = 9 : print dyn( 3 ); ubound( dyn )
var tx = "x"
dim as typeof( tx ) sa( 1 to 2 )
sa( 2 ) = "hello" : print sa( 2 ); lbound( sa )
var mt = MakeThing( )
dim as typeof( mt ) ta( 0 to 1 )
ta( 0 ).n = 7 : print ta( 0 ).n
dim as Thing t2 = ta( 0 ) : print t2.n
var cp = t2
dim as typeof( cp ) tb( 0 to 1, 0 to 2 )
tb( 1, 2 ).n = 12 : print tb( 1, 2 ).n; ubound( tb, 2 )
dim as typeof( first ) one = 4 : print one
dim as typeof( first ) ptr pa( 0 to 1 )
pa( 0 ) = @arr( 1 ) : print *pa( 0 )
sub P( )
    var v = 2.5
    dim as typeof( v ) la( 0 to 1 )
    la( 1 ) = 1.25 : print la( 1 ); ubound( la )
    static as typeof( v ) sb( 0 to 1 )
    sb( 0 ) += 1 : print sb( 0 )
end sub
P( ) : P( )

sub Suite( )
    var v = MakeThing( )
    dim as containers.Array( of typeof( v ) ) held
    held.Push( v )
    print held[ 0 ].n
    var s = "text"
    dim as containers.Array( of typeof( s ) ) hs
    hs.Push( "abc" )
    for each x in hs
        print x
    next
    var d = 2.5
    var d2 = d
    dim as containers.Array( of typeof( d2 ) ) hd
    hd.Push( 1.25 ) : print hd[ 0 ]
    print sizeof( typeof( d2 ) ), sizeof( typeof( v ) )
end sub
Suite( )
