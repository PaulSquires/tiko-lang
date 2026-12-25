'' See ../op-const-param-bad.test.
type H
	n as long
	declare constructor( )
	declare constructor( byval n as long )
end type
constructor H( ) : end constructor
constructor H( byval n as long ) : this.n = n : end constructor
type C
	a as long
	declare operator cast( ) as long
end type
operator C.cast( ) as long : return a : end operator
type U
	n as long
end type
operator +( byref x as const H, byref y as const H ) as long : return x.n + y.n : end operator
operator -( byref x as const H, byval y as const H ) as long : return x.n - y.n : end operator
operator \( byref x as H, byref y as H ) as long : return x.n \ y.n : end operator
sub f1( byref x as const H ) : end sub
dim as H x
dim as C cc
dim as U u1
print x + 5
print 5 + x
print x - 5
print cc + x
print cc * u1
print u1 & "a"
print x + H( 5 )
print x \ 5
f1( 5 )
