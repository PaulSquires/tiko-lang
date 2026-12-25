'' A string value for a 'byref as zstring' or 'byref as wstring' parameter of a constructor, an
'' operator, a method or a property.
type T
    s as string
    declare constructor( )
    declare constructor( byref x as zstring )
    declare operator +=( byref x as zstring )
    declare operator []( byref x as zstring ) as string
    declare property q( byref x as zstring )
    declare sub m( byref x as zstring )
end type
constructor T( ) : end constructor
constructor T( byref x as zstring ) : s = x & len( x ) : end constructor
operator T.+=( byref x as zstring ) : s &= "+" & x : end operator
operator T.[]( byref x as zstring ) as string : return s & "[" & x & "]" : end operator
property T.q( byref x as zstring ) : s = "q" & x : end property
sub T.m( byref x as zstring ) : s = "m" & x : end sub
operator *( byref a as T, byref x as zstring ) as string : return a.s & "*" & x : end operator

type C
    s as string
    declare constructor( byref x as const zstring )
end type
constructor C( byref x as const zstring ) : s = x & len( x ) : end constructor

type W
    s as string
    declare constructor( byref x as wstring )
    declare operator +=( byref x as wstring )
end type
constructor W( byref x as wstring ) : s = x & len( x ) : end constructor
operator W.+=( byref x as wstring ) : s &= "+" & x : end operator

type B
    s as string
    declare operator +=( byval x as string )
    declare operator []( byval x as string ) as string
end type
operator B.+=( byval x as string ) : s = x : x = "changed" : end operator
operator B.[]( byval x as string ) as string : dim r as string = "[" & x & "]" : x = "changed" : return r : end operator
operator *( byref a as B, byval x as string ) as string : dim r as string = a.s & "*" & x : x = "changed" : return r : end operator

type U
    n as long
    declare operator cast( ) as string
end type
operator U.cast( ) as string : return "u" & n : end operator

sub byv( byval x as T ) : print x.s : end sub

dim shared a as string : a = "ab"
dim shared u1 as U : u1.n = 7
dim shared ts as T = T( a )

scope
    print T( a ).s; " "; T( a & "c" ).s; " "; T( "lit" ).s; " "; T( u1 ).s
    print C( a ).s; " "; W( a ).s; " "; W( "lit" ).s; " "; (type<T>( a )).s
    dim pt as T ptr = new T( a ) : print pt->s : delete pt
    byv( a ) : byv( a & "c" )
    dim d as T = a, e as T = T( a ) : print d.s; " "; e.s; " "; ts.s
    static f as T = T( a ) : print f.s
end scope
scope
    dim t1 as T
    t1 += a : t1 += "lit" : t1 += a & "c" : t1 += u1 : print t1.s
    print t1[ a ]; " "; t1 * a
    t1.q = a : print t1.s
    t1.m( a & "d" ) : print t1.s
    dim w1 as W = W( a ) : w1 += a : print w1.s
end scope
scope
    dim b1 as B
    b1 += a : print b1.s; " "; a
    print b1[ a ]; " "; b1 * a; " "; b1 * u1; " "; a
end scope
