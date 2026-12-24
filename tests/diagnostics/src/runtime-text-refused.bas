type P : x as long : y as long : end type
enum E : e1 = 1 : end enum
dim x as long, k as long = 5, p as long ptr = @k, s as string, d as double, z as zstring ptr, u1 as P
x = run( 5 )
x = run( k )
x = run( p )
x = chain( 5 )
x = setdate( 5 )
x = settime( k )
run 5
chain k
x = run( "a", k )
bload u1
bsave p, p
open pipe k for input as #1
x = open( k for input as #1 )
print trim( s, any 5 )
print using k; 5
print dir( d )
print dir( z )
x = run( e1 )
x = run( k = 1 )
