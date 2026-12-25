type Txt
    s as string
    declare operator cast( ) as string
end type
operator Txt.cast( ) as string : return s : end operator
type Bare : n as long : end type
dim z as zstring * 8, zp as zstring ptr = @z, q as zstring ptr = @z
dim t as Txt, e as Bare, l as long, b as boolean, p as long ptr
*zp += q
*zp -= "a"
*zp -= *q
zp[1] *= t
*zp += e
*zp += b
z += 1
p += *zp
*zp and= "a"
*zp andalso= "a"
*zp andalso= q
*zp orelse= t
*zp andalso= e
l &= *zp
