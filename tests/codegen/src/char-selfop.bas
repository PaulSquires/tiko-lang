'' A CHARACTER UNDER A SELF OPERATOR IS ITS CODE: read unsigned, worked wide, stored cut to its size.
type Num
    x as long
    declare operator cast( ) as long
end type
operator Num.cast( ) as long : return x : end operator
type Holder : f as zstring ptr : end type
dim shared calls as long
function ix( ) as long : calls += 1 : return 1 : end function
sub addTo( byref r as zstring )
    r += 2
    r = r + 1
    r -= 1
end sub
sub wideTo( byref r as wstring )
    r += 2
    r shl= 1
    r shr= 1
end sub
dim z as zstring * 8 = "ABC", w as wstring * 8 = "ABC"
dim zp as zstring ptr = @z, wp as wstring ptr = @w

'' every operator, through a pointer
#macro each( op )
    z = "ABC" : w = "ABC"
    *zp op 5
    zp[1] op 3
    *wp op 5
    wp[1] op 3
    print z[0]; z[1]; z[2]; w[0]; w[1]; w[2]
#endmacro
each( += )
each( -= )
each( *= )
each( /= )
each( \= )
each( mod= )
each( and= )
each( or= )
each( xor= )
each( eqv= )
each( imp= )
each( shl= )
each( shr= )
each( andalso= )
each( orelse= )

'' the brackets, the call in a subscript made once, a field, a 'with', an object giving a number
z = "ABC" : ( *zp ) -= 1 : print z
z = "ABC" : zp[ ix( ) ] += 1 : print z; calls
dim h as Holder = ( @z )
z = "ABC" : *h.f += 1 : h.f[1] -= 1 : print z
z = "ABC" : with h : *.f += 1 : .f[2] += 1 : end with : print z
dim n as Num : n.x = 3
z = "ABC" : *zp += n : zp[1] -= n : print z
z = "ABC" : *zp += 0.6 : print z

'' text on the right still appends
z = "ABC" : *zp += "D" : print z

'' a byref name is the same character
z = "ABC" : addTo z : print z
w = "ABC" : wideTo w : print w[0]; w[1]
dim byref r as zstring = z
z = "ABC" : r = 67 : print z
r += 5 : print z; len( z )
r = 3 : print z[0]; z[1]
r = 65.6 : print z
r andalso= 1 : print z[0]
r = 66 : print r + 1; r * 2; 1 - r; -r; not r; r = 66; r < 3
if r then print "set"
if ( r ) then print ( r ) + 1; ( ( r ) ) = 66
dim l as long = r : print l
l = r : print l
r = "xy" : print z

'' ...and the right-hand side of a number's
z = "ABC" : l = 3
l += *zp : print l
l -= zp[1] : print l
l *= *wp : print l
l orelse= *zp : print l
