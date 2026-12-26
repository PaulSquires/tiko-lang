'' The address and the size of a constant text with a wide part: a 'wstring ptr'.
const W = wstr( "ab" )
const W2 = "x" & W & 5
dim as wstring ptr p = @( "a" & wchr( 66 ) & 5 ) : print str( *p ); len( *p )
p = @W2 : print str( *p ); len( *p )
p = @( W + "c" ) : print str( *p ); len( *p ); sizeof( *@( W + "c" ) )
print sizeof( *@W2 ); sizeof( *@wchr( 66, 67 ) ); sizeof( ( @W )[0] ); sizeof( ( @W )[1] ); sizeof( *@"" ); sizeof( *@!"a\n" )
dim shared as wstring ptr g = @( wstr( "b" ) & 5 )
print str( *g ); len( *g )
static as wstring ptr g2( 1 ) = { @( wstr( "b" ) + "q" ), @wstr( "zz" ) }
print str( *g2( 0 ) ); str( *g2( 1 ) )
sub s( byval p as const wstring ptr = @( "de" + wstr( "f" ) ) ) : print str( *p ) : end sub
s : s @( wstr( "g" ) + "h" )
print str( *varptr( ("a" + wstr( "b" )) ) )
print *cast( zstring ptr, @( str( 5 ) + "b" ) ); *@str( "a" )
dim as string * sizeof( *@"abc" ) z : print sizeof( z )
dim a( sizeof( *@W ) ) as byte : print ubound( a )
print len( *@W ); len( *@"abc" )
#if sizeof( *@"abc" ) = 4
print "4"
#endif
dim shared as zstring ptr k = @( "b" & 5 ), h = @( "b" + chr( 65 ) ), i = @str( 5 )
static as zstring ptr k2( 1 ) = { @( "b" + "q" ), @( "zz" & 5 ) }
print *k; *k2( 0 ); *k2( 1 ); *h; *i
dim shared as wstring ptr v1 = @( wstr( "b" ) + "c" ), v2 = @wchr( 66 ), v3 = @wstr( 5 ), v4 = @( "b" & wchr( 66 ) )
print str( *v1 ); str( *v2 ); str( *v3 ); str( *v4 )
