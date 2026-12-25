type R : z as zstring * 8 : zp as zstring ptr : end type
enum E : e1 = 71 : end enum
sub show( byref z as zstring ) : print z[0]; z[1]; z[2] : end sub
sub setc( byref z as zstring ) : z = 88 : dim l as long = 0 : l = z : print l; : end sub
function g( byref z as zstring ) byref as zstring : return z : end function
dim z as zstring * 8 = "abc", zp as zstring ptr = @z, p2 as zstring ptr ptr = @zp
dim d as double = 65.7, b as boolean = true, en as E = e1
( *zp ) = 5 : show( z )
( *zp ) = 300 : show( z )
( *zp ) = d : show( z )
( *zp ) = b : show( z )
*zp = b : show( z )
( ( *zp ) ) = en : show( z )
( zp[1] ) = 67 : show( z )
( **p2 ) = 90 : show( z )
( *( zp + 2 ) ) = 74 : show( z )
( g( z ) ) = 68 : show( z )
setc( z ) : show( z )
print ( *zp ) + 1; ( *zp ) & "x"
dim w as wstring * 8 = "abc", wp as wstring ptr = @w
( *wp ) = 321 : print w[0]; w[1]; w[2]
dim x as R : x.z = "abc" : x.zp = @x.z
( *x.zp ) = 65 : print x.z
