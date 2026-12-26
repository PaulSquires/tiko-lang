'' UTF-8 characters in every constant that becomes wide: they are characters, not bytes.
sub sh( byref n as string, byref w as const wstring )
    print n; len( w );
    for i as integer = 0 to len( w ) - 1 : print w[i]; : next
    print
end sub
#define D1 wstr( "é" )
const W1 = wstr( "é日" )
const K = "é"
dim shared as wstring * 9 a1 = "é"
dim shared as wstring * 9 a2 = wstr( "é" )
dim shared as wstring * 9 a3 = D1
dim shared as wstring * 9 a4 = K
dim shared as wstring * 9 a5 = W1 & 5
dim shared as wstring * 9 a6 = ( "é" )
dim shared as wstring * 3 a7 = "éééé"
dim shared as wstring * 9 a8 = !"é\t"
dim shared as wstring * 9 b1( 1 ) = { "é", D1 }
type T : n as long : w as wstring * 9 : z as zstring * 9 : end type
dim shared as T t1 = ( 5, "é", "k" )
dim shared as T t2( 1 ) = { ( 5, W1, "k" ), ( 6, D1 ) }
type U : w as wstring * 9 = "é" : v as wstring * 9 = wstr( "日" ) & 5 : end type
dim shared as U u1
sub p
  static as wstring * 9 s1 = "é"
  static as wstring * 9 s2 = W1
  static as wstring * 9 s3 = wstr( "é" ) + "z"
  dim as wstring * 9 s4 = W1 + "z"
  const L = wstr( "é" ) + "z"
  static as wstring * 9 s5 = L
  dim as U ul
  sh "s1", s1 : sh "s2", s2 : sh "s3", s3 : sh "s4", s4 : sh "s5", s5 : sh "ul", ul.w : sh "ulv", ul.v
end sub
sh "b0", b1( 0 ) : sh "b1", b1( 1 ) : sh "t1", t1.w : sh "t20", t2( 0 ).w : sh "t21", t2( 1 ).w : sh "u1", u1.w : sh "u1v", u1.v
p
sh "a1", a1 : sh "a2", a2 : sh "a3", a3 : sh "a4", a4 : sh "a5", a5 : sh "a6", a6 : sh "a7", a7 : sh "a8", a8
