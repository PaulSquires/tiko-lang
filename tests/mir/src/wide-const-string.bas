'' ...and where a narrow text is wanted: a byte a character.
const G = !"\u0041\u00e9"
const W = wchr( 66, 67 ), Y = wstr( "k" ) & !"\u0042"
dim as string s = G : print len( s ); s[0]; s[1]
s = G & "x" : print len( s ); s[0]
s = W & 5 : print s
s = Y : print s
s &= Y : print s
s = s & W : print s
dim as zstring * 9 z = Y : print z
z = W & "q" : print z
print len( Y ); len( G & "x" ); asc( G ); asc( Y, 2 )
if s = Y then print "no"
if "kB" = Y then print "eq"
sub p( byref q as string, byval c as const zstring ptr ) : print q; *c : end sub
p Y, "c"
data "a"
print instr( "xkB", Y ); instr( Y, "B" ); str( ucase( Y ) ); str( left( Y, 1 ) )
s = "[" & Y & "]" : print s
