'' A value no operator, setter or parameter takes, over a type whose operators take a structure.
type Plain : as int32 a, b : end type
type Built : as int32 a : declare constructor( ) : declare constructor( byval x as int32 ) : end type
constructor Built( ) : end constructor
constructor Built( byval x as int32 ) : a = x : end constructor
type Other : q as int32 : end type
type Holder
    dim as int32 g
    declare operator let( byval x as Plain )
    declare operator +=( byref x as Plain )
    declare operator []( byref x as Plain ) as int32
    declare property pr( byref x as Plain )
end type
operator Holder.let( byval x as Plain ) : end operator
operator Holder.+=( byref x as Plain ) : end operator
operator Holder.[]( byref x as Plain ) as int32 : return 1 : end operator
property Holder.pr( byref x as Plain ) : end property
type Keeper
    dim as int32 g
    declare operator let( byref x as Built )
end type
operator Keeper.let( byref x as Built ) : g = x.a : end operator
sub take( byval h as Holder ) : end sub
enum Color : red = 3 : end enum

dim as Holder t
dim as Keeper k
dim as Other o
dim as string s
dim as zstring * 8 z
dim as Color e
dim as int32 ptr p
t = s
t = z
t = e
t = p
t = 5
t = o
t += z
t += o
t += e
print t[ z ]
print t[ o ]
t.pr = z
t.pr = o
take( o )
k = p
k = z
dim as const Built cb = Built( 1 )
k = cb
