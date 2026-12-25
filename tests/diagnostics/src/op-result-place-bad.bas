'' See ../op-result-place-bad.test.
type TyV
	a as long
	declare sub show( )
end type
sub TyV.show( ) : end sub
operator -( byref x as TyV ) as TyV : return x : end operator
operator +( byref x as TyV, byref y as TyV ) as TyV : return x : end operator
operator not( byref x as TyV ) byref as TyV : return x : end operator
operator abs( byref x as TyV ) as TyV : return x : end operator
type TyW
	s as string
end type
operator -( byref x as TyW ) as string : return "neg" : end operator
operator +( byref x as TyW, byref y as TyW ) as string : return "sum" : end operator
type TyP
	q as TyV ptr
	declare operator cast( ) as TyV ptr
end type
operator TyP.cast( ) as TyV ptr : return q : end operator
dim as TyP pp
dim as TyV v
dim as TyW w
dim as any ptr p
p = @-v
p = @( -v )
p = @( v + v )
p = @abs( v )
p = @not v
p = varptr( -v )
print abs( v ).a
print strptr( -w )
print strptr( w + w )
swap v, -v
p = @( not v )
print ( abs( v ) ).a
print cast( TyV ptr, pp )->a
