type T : r as long ptr : n as long : declare property br( ) byref as long : end type
property T.br( ) byref as long : return n : end property
function f( ) as long ptr : static s as long : return @s : end function
dim t_ as T, p as long ptr, l as long, m as long, s as string, pt as T ptr = @t_
*t_.r + 1
*p - 1
p[ 0 ] + 1
s[ 0 ] + 1
*f( ) + 1
*cast( long ptr, p ) + 1
*p, 1
*@t_.br = 7
*@pt->br = 7
*@*@t_.br = 7
let( l ) = 3
let( l, m ) = 3
let( l, m ) = p
print ( s + "a" )[ 0 ]
print ( s & 1 )[ 0 ]
