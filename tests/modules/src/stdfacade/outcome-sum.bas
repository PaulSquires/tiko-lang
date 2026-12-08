'' std/outcome on sum types: Optional and Result are sums, so 'match' takes them apart, misses a
'' variant with TKO1250, and the member API is unchanged. 'return None', 'Ok( n )', 'Fail( "x" )'
'' and 'dim ... = None' are target-typed.
#import "std/outcome"
using outcome

'' TARGET-TYPED: the type arguments come from the result type, not the arguments.
function Half( byval n as int64 ) as Result( of int64, ustring )
    if n mod 2 then return Fail( "odd" )
    return Ok( n \ 2 )
end function

function Named( byval id as int64 ) as Optional( of ustring )
    if id = 1 then return Some( "ada" )        '' "ada" alone says string; the result says ustring
    return None
end function

print sizeof( Result( of int64, ustring ) ), sizeof( Optional( of ustring ) )
for i as int64 = 1 to 2
    dim as Result( of int64, ustring ) r = Half( i * 3 )
    match r
        case Ok( v )   : print "ok"; v; " "; r.IsOk( )
        case Fail( e ) : print "fail "; e; " "; r.IsOk( )
    end match
    match Named( i )
        case Some( s ) : print "some "; s
        case None      : print "none"
    end match
next
dim as Optional( of int64 ) o = None, o9 = None( )
print o9.HasValue( ), o.HasValue( ), o.ValueOr( 9 )
o.Assign( 4 )
print o.HasValue( ), o.Value( ), match o
    Some( x ) if x > 3 => "big"
    any                => "small"
end match
o.Clear( )
print o.HasValue( )
