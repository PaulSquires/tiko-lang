const cl = -3
const cs as single = -2.5
dim l as long, d as double, u as uinteger, ul as ulongint, uw as ulong
dim cst as const string = "ab", cz as const zstring * 4 = "ab", k as integer
var a = sgn( d )
#print typeof( sgn( l ) )
#print typeof( sgn( d ) )
#print typeof( sgn( cl ) )
#print typeof( sgn( cs ) )
#print typeof( a )
#print typeof( abs( u ) )
#print typeof( int( ul ) )
#print typeof( fix( u ) )
#print typeof( frac( u ) )
#print typeof( abs( uw ) )
#print typeof( cst[k] )
#print typeof( @cst[k] )
#print typeof( @cz[k] )
