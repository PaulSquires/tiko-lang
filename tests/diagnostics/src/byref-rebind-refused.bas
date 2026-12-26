type T
    as long x
end type
type U
    as long y
end type
dim as long a, b, arr( 3 )
dim as string s
dim as T t1
dim as const long c = 5
const K = 5
dim as long ptr p, p2
function f( ) as long : return 1 : end function
dim byref r as long = a
dim byref rt as T = t1
@a = @b
@t1.x = @b
@rt.x = @b
@arr( 1 ) = @b
@f( ) = @b
@K = @b
r = @b
@r = "text"
@r *= 2
@r &= 1
@r andalso= 1
@r = t1
@a
@f
p &= 1
p += p2
s andalso= 1
s orelse= "x"
dim byref rk as integer = K
sub st( byval v as long, byref w as long )
    dim as long l( 3 )
    static byref q as long = v
    static byref q2 as long = l( 1 )
end sub
