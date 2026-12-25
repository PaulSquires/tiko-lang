type us : as long x : declare operator cast( ) as string : end type
type ub : as long x : declare operator cast( ) as boolean : end type
type u0 : as long x : end type
type ul : as long x : declare operator cast( ) as long : end type
type tb : as zstring * 4 z : end type
dim as zstring * 8 z = "ABC"
dim as string s = "ABC"
dim as zstring ptr zp = @z
dim byref r as zstring = z
dim as us t
dim as ub b
dim as u0 o
dim as ul n
dim as tb f
print *zp - t
print *zp * b
print *zp < b
print z - n
print z * n
print *zp & o
print s & o
*cast( zstring ptr, @z ) += 1
cptr( zstring ptr, @z )[0] += 1
print *cast( zstring ptr, @z ) + 1
print *cast( zstring ptr, @f.z ) mod 7
print *strptr( z ) + 1
dim as long q = *cast( zstring ptr, @z )
print s[ *cast( zstring ptr, @z ) ]
r = n
