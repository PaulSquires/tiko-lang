'' fbc #525: '#print' shows fbc's text -- the raw line, blanks collapsed, only a LEADING macro
'' expanded (function-like and builtins too, arguments expanded), a LEADING literal as its value.
#define M1 hello
#define M2(x) x + 1
#define M5 foo M1
#define G(x) "in" x
#print   M1   spaced    out
#print M2(1) M1
#print M5
#print G(M1) z
#print "x""y" "r"
#print __FB_QUOTE__( a "b" ) tail
#print f(1,2)  g ( 3 )
#print __FB_QUOTE__( __FB_EVAL__( "a""b" ) )
