'' 'dim byref as T r = x' binds x's storage as a T, so nothing converts. fbc-modern 1.20 refuses
'' each mismatch below with error 24; tiko judged only a plain name with a builtin on both
'' sides, so 'double <- a( 0 )' over longs bound and read garbage. It also refused the same-width
'' integers fbc binds. See symbols/byreffit.tiko.
type Animal extends object
    as int32 legs
end type
type Dog extends Animal
    as int32 tail
end type
enum Color
    red, green
end enum
dim as int32 a(1) = {7, 8}
dim as int32 n = 7
dim as const int32 k = 7
dim as int32 ptr np = @n
dim as any ptr vp = np
dim as zstring * 8 z = "x"
dim as Animal an
dim as Dog dg

dim byref as float64 r1 = a( 0 )
dim byref as float64 r2 = *np
dim byref as Dog r3 = an
dim byref as Color r4 = n
dim byref as int32 r5 = k
dim byref as string r6 = z
dim byref as int32 ptr r7 = vp
dim as Dog dogs(1)
for each byref c1 as Color in a : next

'' Accepted, as fbc does: an integer of the same width, a boolean over a byte, a base over a
'' derived, an added const, the same rules through a pointer, a zstring over 'zstring * N'.
dim byref as uint32 s1 = a( 1 )
dim as int8 b8 = 1
dim byref as boolean s2 = b8
dim byref as Animal s3 = dg
dim byref as const int32 s4 = n
dim byref as uint32 ptr s5 = np
dim byref as zstring s6 = z
for each byref d1 as Animal in dogs : next
