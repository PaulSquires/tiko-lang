type tb : as long x : end type
type td extends tb : as long y : end type
type ul : as long x : declare operator cast( ) as long : end type
type up : as long x : declare operator cast( ) as any ptr : end type
type ug : as long x : declare operator cast( ) as long ptr : end type
type ux : as td ptr d : declare operator cast( ) as td ptr : end type
type ue extends ug : as long y : end type
type us : as long x : declare operator cast( ) as string : end type
type h : as long n : declare constructor( ) : declare constructor( byval as long ) : end type
type k : as long m : declare constructor( ) : declare constructor( byref as const h ) : end type
type kv : as long m : declare constructor( ) : declare constructor( byval as const h ) : end type
dim as ul n
dim as up a
dim as ug g
dim as ux x
dim as ue e
dim as us s
dim as wstring * 8 w = "ABC"
dim as string * 4 f
dim as any ptr p
print cast( any ptr, g )
print cptr( long ptr, a )
print cast( tb ptr, x )
print cast( zstring ptr, g )
p = e
dim as any ptr q = e
dim as any ptr q2 = ( e )
dim as zstring * 4 z1 = g
dim as wstring * 4 w1 = g
dim as string * 4 f1 = g
dim as string * 4 f2 = n
f = g
f = n
print w & s
dim as k k1 = 5
dim as kv k2 = 5
dim as k k3 = k( 5 )
dim as k k4 = type<k>( 5 )
print type<k>( 5 ).m
dim as k ptr k5 = new k( 5 )
