'' What a type with an 'operator cast' is as an operand: '-', 'not', math, IIF, SWAP and a by-value
'' argument. Each line is what fbc 1.10.1 and 1.20 print.
type V : x as long : end type
operator -( byref a as V ) as V : return type<V>( -a.x ) : end operator
operator not( byref a as V ) as V : return type<V>( 1000 + a.x ) : end operator
operator -( byval a as V, byval b as V ) as long : return a.x * 100 - b.x : end operator
type UV : z as long : declare operator cast( ) as V : end type
operator UV.cast( ) as V : return type<V>( 7 ) : end operator
'' to V and to a number: the operator over V wins, in either order
type VL : z as long : declare operator cast( ) as V : declare operator cast( ) as long : end type
operator VL.cast( ) as V : return type<V>( 8 ) : end operator
operator VL.cast( ) as long : return 3 : end operator
type LV : z as long : declare operator cast( ) as long : declare operator cast( ) as V : end type
operator LV.cast( ) as long : return 3 : end operator
operator LV.cast( ) as V : return type<V>( 8 ) : end operator
'' 'byref as zstring' as a number is its first character
type Z : s as zstring * 8 : declare operator cast( ) byref as zstring : end type
operator Z.cast( ) byref as zstring : return s : end operator
type W : s as wstring * 8 : declare operator cast( ) byref as wstring : end type
operator W.cast( ) byref as wstring : return s : end operator
enum E : e1 = 1 : e2 : end enum
type C : v as long : declare operator cast( ) as E : end type
operator C.cast( ) as E : return e2 : end operator
type L : v as long : declare operator cast( ) as long : end type
operator L.cast( ) as long : return 4 : end operator

function byv( byval a as V ) as long : return a.x : end function

dim u as UV, a as VL, b as LV, w1 as V
print "minus"; ( -u ).x; ( -a ).x; ( -b ).x
print "not"; ( not u ).x; ( not a ).x
w1 = -u : print "assigned"; w1.x
print "binary"; w1 - u; u - w1
print "argument"; byv( u ); byv( w1 )

dim z1 as Z : z1.s = "A" : dim zh as Z : zh.s = chr( 200 )
print "zstring"; -z1; not z1; abs( z1 ); sgn( z1 ); sqr( z1 ); int( z1 )
print "above 127"; -zh; not zh; abs( zh )
dim w2 as W : w2.s = "A" : print "wstring"; -w2; not w2; abs( w2 )
static zs as Z : zs.s = "B" : print "static"; -zs

dim c1 as C, l1 as L, k as long = 5
dim en as E = c1 : print "enum"; en
print "iif"; iif( l1, 1, 2 )
for i as long = l1 to 6 step l1 : print "for"; i : next
print "any"; instrrev( "xAy", any z1 ); instr( "xAy", any z1 )
type XB extends zstring : d as zstring * 8 : end type
type X extends XB : declare operator cast( ) byref as const zstring : end type
operator X.cast( ) byref as const zstring : return d : end operator
dim x1 as X : x1.d = "42" : print "extends zstring"; clng( x1 ); cdbl( x1 ); valint( x1 )
