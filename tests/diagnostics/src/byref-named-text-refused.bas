type Z8 as zstring * 8
type W8 as wstring * 8
type S8 as string * 8
dim shared as Z8 z
dim shared as W8 w
dim shared as S8 s
dim shared as string t
dim byref a1 as zstring * 8 = z
dim byref a2 as wstring * 8 = w
dim byref a3 as string * 8 = s
declare sub b1( byref a as zstring * 8 )
declare sub b2( byval a as Z8 )
declare sub b3( byref a as S8 )
declare function b4( ) as Z8
declare function b5( ) byref as zstring * 8
declare function b6( ) byref as S8
dim as sub( byref a as zstring * 8 ) c1
dim as sub( byval a as Z8 ) c2
dim as function( ) as Z8 c3
dim as sub( byref a as S8 ) c4
dim byref d1 as W8 = "narrow"
dim byref d2 as Z8 = wstr( "wide" )
dim byref d3 as S8 = "lit"
dim byref d4 as S8 = t
dim byref d5 as S8 = z
dim byref d6 as string = ( "lit" )
dim byref d7 as wstring = chr( 65 )
dim byref d8 as zstring = !"\u0041"
dim byref d9 as zstring = str( t )
function e1( ) byref as W8
    return "narrow"
end function
function e2( ) byref as Z8
    return wstr( "wide" )
end function
function e3( ) byref as string
    return ( "lit" )
end function
