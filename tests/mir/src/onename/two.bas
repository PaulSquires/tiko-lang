#import "std/containers"
#include once "shared.ti"
type Item
    as int32 z( 0 to 9 )
    as int32 n = 2
    as string s
end type
type Holder( of T )
    as string pad
    as T x
    declare function Tell( ) as string
end type
function Holder( of T ).Tell( ) as string : return "two" & x.n : end function

sub Other( )
    dim as Item a
    dim as containers.Array( of Item ) l
    l.Push( a ) : l.Push( a )
    dim as Holder( of Item ) h
    dim as Pair_( of Common_ ) sh
    print "two"; a.n; l[1].n; sizeof( Item ); " "; h.Tell( ); sh.Total( )
    dim as int32 k = 20
    dim as delegate function( ) as int32 f = function[ byval k, byval a ]( ) as int32 : return k + a.n + a.z( 9 ) : end function
    print "two closure"; f( )
end sub
