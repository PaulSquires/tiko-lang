'' A REDIM whose byte count does not fit an integer.
'' No -e: a failed REDIM sets ERR and leaves the array as it was.
dim as long e
dim as ulong w = &h80000000, h = &h80000000
dim px( ) as ulong
redim px( 0 to w - 1, 0 to h - 1 )
e = err : print "product of the sides"; e; ubound( px, 1 ); ubound( px, 2 )

dim as integer top = cast( integer, 1 ) shl 62
dim a( ) as ulong
redim a( 0 to top - 1 )
e = err : print "count times size"; e; ubound( a )
redim a( 0 to 3 )
a( 3 ) = 33
redim preserve a( 0 to top - 1 )
e = err : print "preserve"; e; ubound( a ); a( 3 )
a( 3 ) = 44
redim preserve a( 0 to 7 )
e = err : print "still usable"; e; ubound( a ); a( 3 ); a( 7 )

'' 24 bytes an element: 2^61 of them are 3 times 2^64.
dim s( ) as string, u( ) as ustring
redim s( 0 to (cast( integer, 1 ) shl 61) - 1 )
e = err : print "strings"; e; ubound( s )
redim u( 0 to (cast( integer, 1 ) shl 61) - 1 )
e = err : print "ustrings"; e; ubound( u )
redim s( 0 to 1 )
s( 1 ) = "one"
redim preserve s( 0 to (cast( integer, 1 ) shl 61) - 1 )
e = err : print "strings, preserve"; e; ubound( s ); " "; s( 1 )

'' Too large for the memory there is, but not for an integer: the clearing used to run on the
'' null pointer.
redim s( 0 to (cast( integer, 1 ) shl 57) - 1 )
e = err : print "no such memory"; e
