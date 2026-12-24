type B : z as long : declare operator cast( ) as boolean : end type
operator B.cast( ) as boolean : return true : end operator
type C : z as long : declare operator cast( ) as string : declare operator cast( ) as long : end type
operator C.cast( ) as string : return "12" : end operator
operator C.cast( ) as long : return 4 : end operator
type U : z as long : declare operator cast( ) as long : end type
operator U.cast( ) as long : return 7 : end operator
type T
  v as long
  declare constructor( ) : declare constructor( byref x as long )
  declare operator +=( byref x as long )
end type
constructor T( ) : end constructor
constructor T( byref x as long ) : v = x : end constructor
operator T.+=( byref x as long ) : v += x : end operator
type D : v as double : declare constructor( byref x as double ) : end type
constructor D( byref x as double ) : v = x : end constructor
type L : v as long : declare constructor( byval x as long ) : end type
constructor L( byval x as long ) : v = x : end constructor
type R : v as long : declare constructor( byref x as long ) : end type
constructor R( byref x as long ) : v = x : end constructor
function mk( byref b1 as B ) as T : return b1 : end function
sub take( byval q as T ) : print "arg"; q.v : end sub
dim b1 as B, c1 as C, u1 as U
dim shared gb as B
print "call"; T( b1 ).v; D( b1 ).v; T( gb ).v
dim as T t1 = b1 : print "dim"; t1.v
var p = new R( c1 ) : print "new"; p->v : delete p
print "tlit"; type<T>( b1 ).v
print "ret"; mk( b1 ).v
take b1
dim as T ta( 1 ) = { b1, b1 } : print "arr"; ta( 1 ).v
t1 += b1 : print "op"; t1.v
print "ident"; L( u1 ).v; type<L>( u1 ).v
