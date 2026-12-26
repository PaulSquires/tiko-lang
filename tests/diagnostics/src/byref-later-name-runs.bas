type T : x as long : declare destructor( ) : end type
destructor T( ) : print "d"; x : end destructor
type V : n as long : declare property br( ) byref as long : end type
property V.br( ) byref as long : return n : end property
type us : x as long : declare operator cast( ) as string : end type
operator us.cast( ) as string : return "x" : end operator
extern ea as long, byref er as long
dim shared g as long
dim shared ea as long, byref er as long = g
dim shared ga as long, byref gr as long = ga
namespace NS
    dim a as long, byref r as long = a
end namespace
function f( ) as long : return 7 : end function
sub s( )
    static a as long, byref r as long = a
    r += 5 : print a
end sub
scope
    dim a as long, byref r as long = a, b as long = 4, byref q as long = b
    r = 5 : q += 1 : print a; b
end scope
scope
    dim i as long = 3
    dim byref r as long = i, n as long = r, m as long
    n = 7 : r += 1 : m = 1 : print i; n; m
end scope
scope
    dim i as long = 1, j as long = 2
    dim byref as long r = i, q = j
    r = 6 : q = 5 : print i; j
end scope
scope
    var a = 5, byref r = a, b = 6, byref q = b
    r = 6 : q = 7 : print a; b
end scope
scope
    dim a( 2 ) as long, byref r as long = a( 1 ), z as zstring * 8 = "ABC", byref t_ as zstring = z
    r = 5 : t_ = "Q" : print a( 1 ); " "; z
end scope
scope
    dim a as T, byref r as T = a, b as T
    r.x = 1 : b.x = 2
end scope
scope
    dim pf as function( ) as long = @f, byref r as function( ) as long = pf
    print r( )
end scope
s( ) : s( )
gr = 8 : er = 9 : NS.r = 10 : print ga; g; NS.a
'' a character still, and the text's own size
scope
    dim z as zstring * 8 = "ABC", zp as zstring ptr = @z, i as long = 1, l as long, v1 as V, u as us
    dim cz as const zstring * 8 = "ABC", ub( 3 ) as ubyte, w as wstring * 8 = "ABC", us_ as ustring = "u"
    static gz as zstring * 8 = "ABC"
    ub( 0 ) = 65
    print *cast( const zstring ptr, @z ) + 1; *cast( zstring ptr, @cz ) + 1
    print *cast( zstring ptr, cast( const zstring ptr, @ub( 0 ) ) ) + 1; peek( zstring, zp ) + 1
    print *cast( zstring ptr, @gz + 1 ) + 1; peek( zstring, @gz + 1 ) + 1
    if *cast( zstring ptr, @gz + i ) then print "c1"
    if *cast( zstring ptr, @gz + 1 ) = 66 then print "c2"
    if *cast( ubyte ptr, @ub( 0 ) ) then print "c3"
    if peek( ubyte, @ub( 0 ) ) then print "c4"
    print iif( *cptr( long ptr, @ub( 0 ) ), 1, 2 ); -*cast( ubyte ptr, @ub( 0 ) )
    var p = @z, wq = @w
    print sizeof( p[ i ] ); sizeof( *p ); sizeof( *@z ); sizeof( ( @z )[ i ] ); sizeof( *wq ); sizeof( z )
    print sizeof( *cast( zstring ptr, @l ) ); sizeof( peek( zstring, @z ) ); sizeof( *zp ); len( *p )
    *@v1.br += 7 : *( @v1.br ) += 1 : print v1.n
    print us_ & "a" & u; " "; z & "a" & u
    print w + us_ & "a"; " "; us_ + w & u
end scope
