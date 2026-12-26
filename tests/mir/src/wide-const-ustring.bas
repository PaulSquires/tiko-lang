'' A constant with a wide part, a '\u' escape or a character past 255, stored in and joined to ustrings.
sub sh( byref w as ustring )
  print len( w ); : for i as integer = 1 to len( w ) : print asc( w, i ); : next : print
end sub
const G = !"\u65e5\u00e9"
const W = wchr( 9731 ), X = "a" & wchr( 9731 ) & 5, Y = wstr( "é" ), Z = G & "k"
dim as ustring a = G, b : sh a
a = W : sh a
a = X : sh a
a = Y : sh a
a = Z : sh a
b = G & "x" : sh b
b = "x" & W : sh b
b = X + G : sh b
b = a & W : sh b
b = a & 5 & G : sh b
b = W & 7 : sh b
b = G & a : sh b
b += G : sh b
b &= X : sh b
sh G : sh W : sh X : sh G & "q" : sh a & G
if a = Z then print "eq"
if a = G then print "no"
if b = W then print "no"
b = W : sh b
b = left( G, 1 ) & "z" : sh b
b = ( W ) : sh b
dim as ustring * 5 f = G : sh f
f = X : sh f
type T : u as ustring : end type
dim as T t : t.u = G : sh t.u
t.u = W & "e" : sh t.u
dim as ustring ar( 1 ) = { G, W } : sh ar( 0 ) : sh ar( 1 )
select case a
case W : print "no"
case Z : print "Z"
end select
function r( ) as ustring : return X : end function
sh r( )
