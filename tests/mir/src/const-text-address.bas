'' '@' OF A TEXT KNOWN WHILE COMPILING is the address of its characters, a 'zstring ptr', whatever
'' spells it. fbc 1.10.1 and 1.20 print the same. '@str( 5 )' was a 'string ptr' to tiko.
const K = "kon", KC = chr( 67 ), KS = str( 7 )
print *@str( 5 ); " "; *@str( -5 ); " "; *@str( 5.5 ); " "; *@str( true ); " "; *@str( "ab" ); " "; *@str( chr( 66 ) )
print *@chr( 65 ); " "; *@chr( 65, 66 ); " "; *@(chr( 65 )); " "; *@("a" + "b"); " "; *@("a" & 5); " "; *@(K & KC & 1)
print *@K; " "; *@KC; " "; *@KS; " "; *@"lit"; " "; *varptr( "abc" ); " "; *varptr( str( 8 ) )
print *strptr( str( 5 ) ); " "; *sadd( chr( 65 ) )
dim w as wstring ptr = @wstr( 5 ), x as wstring ptr = @wstr( "ab" ), y as wstring ptr = @wchr( 65, 66 )
dim v as wstring ptr = @wstr( 5.5 ), t as wstring ptr = @wstr( true )
print str( *w ); " "; len( *w ); " "; str( *x ); " "; str( *y ); " "; str( *v ); " "; str( *t )
dim p as zstring ptr = @str( 5 ) : print *p; len( *p )
dim shared g as zstring ptr = @str( 6 ) : print *g
static s as zstring ptr = @chr( 65 ) : print *s
type R : p as zstring ptr = @str( 9 ) : end type
dim r_ as R, a( 1 ) as zstring ptr = { @str( 1 ), @chr( 65 ) } : print *r_.p; *a( 0 ); *a( 1 )
sub f( byval q as zstring ptr ) : print *q : end sub
f @str( 5 ) : f @( "a" & 5 )
print len( *@str( 55 ) ); asc( *@chr( 66 ) ); (@str( 5 ))[ 0 ][ 0 ]; *@str( 5 ) & "x"
var q = @str( 5 ) : print *q
dim n as integer = 5 : print *iif( n, @str( 5 ), @chr( 65 ) )
sub named( ) : print *@__function__ : end sub
named( )
const KW = wstr( "wi" ), KN = "n" & 7
dim kwp as wstring ptr = @KW : print str( *kwp ); len( *kwp ); " "; *@KN
