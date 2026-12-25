'' Two types of one name in two blocks and at module level, each with its own hidden procedures.
#import "std/containers"
type Base_ extends object
    as int32 k
    declare virtual function Who( ) as string
    declare virtual destructor( )
end type
function Base_.Who( ) as string : return "base" : end function
destructor Base_( ) : end destructor

scope
    type Item
        as string s = "text"
        as int32 n = 1
    end type
    type D extends Base_
        as string s
        as int32 n = 10
    end type
    dim as Item a, b = a
    dim as containers.Array( of Item ) l
    l.Push( a ) : l.Push( b )
    dim as D d1
    dim as Base_ ptr p = new D
    print "A"; a.n; l[1].n; " "; l[1].s; d1.n; cint( *p is D )
    delete p
end scope
scope
    type Item
        as int32 z( 0 to 9 )
        as int32 n = 2
    end type
    type D extends Base_
        as int32 z( 0 to 9 )
        as int32 n = 20
    end type
    dim as Item a, b = a
    dim as containers.Array( of Item ) l
    l.Push( a ) : l.Push( b )
    dim as D d1
    dim as Base_ ptr p = new D
    print "B"; a.n; l[1].n; d1.n; cint( *p is D )
    delete p
end scope

sub InProc( )
    type Item
        as int32 n, z
    end type
    dim as Item a = ( 3, 4 )
    dim as containers.Array( of Item ) l
    l.Push( a )
    print "C"; a.n; l[0].n
end sub
InProc( )
type D extends Base_
    as int32 z( 0 to 4 )
    as int32 n = 30
end type
dim as D d0
print "D"; d0.n
