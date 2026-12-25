type T : x as long : end type
dim t1 as T, s as string
#print typeof( -t1 )
#print typeof( t1 + 1 )
dim n as typeof( not t1 )
print sizeof( typeof( s - 1 ) )
type D extends T : y as long : end type
dim q as typeof( D.nope )
