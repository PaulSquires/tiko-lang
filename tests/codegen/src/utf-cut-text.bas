'' UTFToChar and UTFToWChar on text cut in the middle of a character.
#include "utf_conv.bi"
'' The bytes, a NUL, and then bytes that must never be read.
function Hex8( byval p as ubyte ptr, byval n as integer ) as string
    dim as string r
    for i as integer = 0 to n - 1
        r &= " " & hex( p[i], 2 )
    next
    return r
end function
sub Show( byref what as string, byref bytes as string )
    dim as string b = bytes & chr( 0 ) & "SECRET" & chr( 0 )
    dim as integer n
    dim as ubyte ptr c = cptr( ubyte ptr, UTFToChar( UTF_ENCOD_UTF8, strptr( b ), 0, @n ) )
    print what; ":"; n; Hex8( c, n );
    deallocate( c )
    dim as wstring ptr w = UTFToWChar( UTF_ENCOD_UTF8, strptr( b ), 0, @n )
    print " |"; n;
    for i as integer = 0 to n - 1
        #ifdef TIKO_OS_WINDOWS
            print " "; hex( cptr( ushort ptr, w )[i] );
        #else
            print " "; hex( cptr( ulong ptr, w )[i] );       '' UTF-32
        #endif
    next
    print
    deallocate( w )
end sub
Show( "whole", "a" & chr( &hC3, &hA9 ) & "b" )
Show( "two bytes, one there", "a" & chr( &hC3 ) )
Show( "three, two there", "a" & chr( &hE2, &h82 ) )
Show( "four, one there", "a" & chr( &hF0 ) )
Show( "cut inside", chr( &hE2, &h82 ) & "xy" )
Show( "a pair", chr( &hF0, &h9F, &h98, &h80 ) & "z" )
'' UTF-16 that ends after the first half of a pair
dim as ushort u( 0 to 5 ) = { asc( "a" ), &hD83D, 0, asc( "S" ), asc( "S" ), 0 }
dim as integer n
dim as ubyte ptr c = cptr( ubyte ptr, UTFToChar( UTF_ENCOD_UTF16, @u( 0 ), 0, @n ) )
print "half a pair:"; n; " "; chr( c[0] )
deallocate( c )
