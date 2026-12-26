type Z8 as zstring * 8
type W8 as wstring * 8
type S8 as string * 8
type PZ as sub( byref as Z8 )
type FZ as function( ) byref as const Z8
dim shared as Z8 gz = "shared"
dim shared as W8 gw = "wide"
dim shared byref sr as Z8 = gz

declare sub Show( byref a as Z8 )
declare function Again( ) byref as Z8
sub Show( byref a as zstring )          '' the plain text is the same parameter
    print a; len( a ); sizeof( a )
end sub
function Again( ) byref as Z8
    return gz
end function
sub Wide( byref a as const W8 )
    print str( a ); len( a )
end sub
sub Bare( byref a as Z8 = "default" )
    a[ 0 ] = 68
    print a
end sub
function Lit( ) byref as const Z8
    return "literal"
end function
type T
    z as Z8
    declare constructor( byref a as Z8 )
    declare function Get( ) byref as Z8
end type
constructor T( byref a as Z8 )
    z = a
end constructor
function T.Get( ) byref as Z8
    return z
end function
sub Statics( )
    static byref r as Z8 = gz
    static as typeof( gz ) own = "own"
    dim byref q as typeof( own ) = own
    print r; " "; q
end sub

dim as Z8 z = "ABC"
dim byref r as Z8 = z
dim byref c as const Z8 = z
r = "XYZ"
print z; " "; c; " "; sr; sizeof( r )
Show( z ) : Show( r ) : Wide( gw )
Bare( z )
print z; " "; Lit( )
Again( ) = "again"
print gz
dim as T o = T( z )
o.Get( ) = "field"
print o.z; " "; o.Get( )
Statics( )
dim as PZ p = @Show
dim as FZ f = @Lit
p( gz ) : print f( )
dim as W8 w = "W"
dim byref rw as W8 = w
rw &= "w" : print str( w ); len( rw )
dim as S8 s = "S"
dim byref rs as S8 = s
print rs[ 0 ]

'' A text known here is a place too.
const K = "constant"
const KW = wstr( "constant" )
dim byref t1 as zstring = chr( 65, 66 )
dim byref t2 as zstring = "a" "b"
dim byref t3 as zstring = K
dim byref t4 as wstring = wstr( "w" )
dim byref t5 as wstring = wchr( 65, 66 )
dim byref t6 as wstring = !"\u0041b"
dim byref t7 as wstring = KW
dim shared byref t8 as wstring = wstr( "ab" )
var byref t9 = K
var byref u1 = !"\u0041b"
var byref u2 = wstr( "ab" )
function Kz( ) byref as zstring
    return K
end function
function Kw2( ) byref as wstring
    return !"\u0041b"
end function
print t1; " "; t2; " "; t3; " "; str( t4 ); " "; str( t5 ); " "; str( t6 ); len( t6 ); " "; str( t7 ); " "; str( t8 )
print t9; " "; str( u1 ); len( u1 ); " "; str( u2 ); " "; Kz( ); " "; str( Kw2( ) )
print procptr( getkey( ) ) = procptr( getkey )
