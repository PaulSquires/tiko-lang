type UL : n as long : declare operator cast( ) as long : end type
operator UL.cast( ) as long : return n : end operator
type UZ : z as zstring * 8 : declare operator cast( ) byref as zstring : end type
operator UZ.cast( ) byref as zstring : return z : end operator
type UP : p as long ptr : declare operator cast( ) as long ptr : end type
operator UP.cast( ) as long ptr : return p : end operator
type UA : p as any ptr : declare operator cast( ) as any ptr : end type
operator UA.cast( ) as any ptr : return p : end operator
enum E : e1 = 65 : end enum
scope
    dim s as string = "abcdef", w as wstring * 9 = "ZY", w8 as wstring * 9 = "ABCDEF", f as string * 5 = "qrstu", s2 as string = "ZaZ"
    mid( s, 1 ) = w : print s
    print string( 2, f ); ltrim( s2, any w ); rtrim( s2, any w ); trim( "xax", any w ); trim( "ZYxZY", w )
    lset s, w : print s; "." : rset s, w : print s; "." : lset f, w : print f; "."
    mid( w8, 2 ) = s2 & "" : print len( w8 ); w8[0]; w8[1]; w8[4]
end scope
scope
    dim a( 3 ) as long = { 10, 20, 30, 40 }, p as long ptr = @a( 0 ), x as UL, u2 as UP, uz1 as UZ, d as double
    x.n = 2 : print *( @p[ x ] ); p[ x ]
    uz1.z = "2.5" : poke double, @d, uz1 : print d
    for i as double = 1 to uz1 : print i; : next : print
    u2.p = @a( 2 ) : for q as long ptr = @a( 0 ) to u2 : print *q; : next : print
end scope
scope
    dim en as E = e1, s as string = "ptr", ua1 as UA
    print peek( string, @s )
    if en = 0 then print *cptr( zstring ptr, en ); peek( string, en ) : poke string, en, "a"
    ua1.p = allocate( 8 ) : deallocate( ua1 ) : deallocate( 0 )
    print dir( 5 ); "."
end scope
scope
    dim z as zstring * 20 = "nofile1", e8 as zstring * 20 = "utf8", zp as zstring ptr = @z, q as any ptr, l1 as long = 1
    print dir( z, 1 ); "."; dir( *zp, 16 ); "."; name( zp, "a" )
    zp = @e8 : open "tests/codegen/src/builtin-args.bas" for input encoding zp as #1 : print err : close
    print open( "I", 1, "zz" ) : open "I", 1, "zz" : print err
    print dylibsymbol( q, l1 ) = 0
end scope
type ZZ extends zstring : b as string : declare operator cast( ) byref as zstring : end type
operator ZZ.cast( ) byref as zstring : return *strptr( b ) : end operator
scope
    dim a as ZZ, b as ZZ : a.b = "one" : b.b = "two"
    swap str( a ), b : print str( a ); str( b )
end scope
