type L : p as long ptr : n as long : end type
type C : p as const long ptr : end type
dim shared as const long k = 5
dim shared as long m
dim as const long ptr ck = @k
dim as long ptr mk = @m
dim as long f = 1
dim as long ptr a( 1 ) = { @k, 0 }
dim as long ptr a2( 1 ) = { 0, ck }
dim as any ptr a3( 0 ) = { @k }
dim as L u = ( @k, 1 )
dim as L u2 = type<L>( ck, 1 )
dim as L u3( 0 ) = { ( @k, 2 ) }
dim as const long ptr a4( 1 ) = { @k, @m }
dim as C u4 = ( @k )
dim as L u5 = ( @m, 1 )
mk = iif( f, ck, mk )
mk = iif( f, mk, ck )
dim as long ptr i2 = iif( f, @k, @m )
ck = iif( f, mk, ck )
print *iif( f, mk, ck )
