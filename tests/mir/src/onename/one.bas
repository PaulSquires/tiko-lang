#import "std/containers"
#include once "shared.ti"
type Item
    as string s
    as int32 n = 1
end type
type Holder( of T )
    as T x
    declare function Tell( ) as string
end type
function Holder( of T ).Tell( ) as string : return "one" & x.n : end function
declare sub Other( )

dim as Item a
dim as containers.Array( of Item ) l
l.Push( a ) : l.Push( a )
dim as Holder( of Item ) h
dim as Pair_( of Common_ ) sh
print "one"; a.n; l[1].n; sizeof( Item ); " "; h.Tell( ); sh.Total( )
dim as int32 k = 11
dim as delegate function( ) as int32 f = function[ byval k, byval a ]( ) as int32 : return k + a.n : end function
print "one closure"; f( )
Other( )
