'' Folded arithmetic of singles is worked, and kept, as a double; a named single is rounded.
const C1 = ((16777216.0f + 1) = 16777217.0)
const C2 = ((16777216.0f + 1) = 16777216)
const C3 = 16777217 - 16777216.0f
const C4 = ((16777217 * 1.0f) = 16777216.0)
const C5 = ((0.1f * 3) = 0.30000000447034836)
const C8 = ((0.1f + 0.2f) = 0.3f)
const A = 16777217
const B as single = 1
const C9 = ((A * B) = 16777216.0)
const C10 = A / B
const C11 = A + B
const C12 as double = A * B
const C13 as double = 16777217 + 1.0f
const C14 = (sizeof( long ) + 16777213) * 1.0f = 16777216.0
print C1; C2; C3; C4; C5; C8; C9; C10; cdbl( C11 ); C12; C13; C14
dim shared as double d1 = 16777217 * 1.0f, d2 = 16777217 / 1.0f, d3 = 16777216.0f + 1, d4 = 0.1f + 0.2f, d5 = A * B
print d1; d2; d3; d4; d5
enum : X = (16777217 * 1.0f) = 16777216.0 : end enum
print X
dim as double e1 = 16777217 * 1.0f, e2 = 16777217 / 1.0f, e3 = 16777216.0f + 1, e4 = 0.1f + 0.2f, e5 = A * B
print e1; e2; e3; e4; e5
print (16777216.0f + 1) = 16777217.0; (0.1f * 3) = 0.30000000447034836; 16777217 = 16777216.0f
scope
  const D9 = 0.1f + 0.2f
  const E as double = D9
  const G2 = D9 * 1.0
  const G3 = (D9 = 0.3000000044703484)
dim as double l = D9
print E; G2; G3; l; D9; cdbl( D9 ); D9 + 0.0
#if D9 = 0.3000000044703484
print "un"
#endif
#if cast( long, 2.5 ) = 2 and cast( double, 1 ) / 2 = .5
print "c"
#endif
dim as single s = 0.1f + 0.2f : print cdbl( s )
dim as single aa( 1 ) = { 0.1f + 0.2f, 16777217 } : print cdbl( aa( 0 ) ); cdbl( aa( 1 ) )
print cdbl( csng( 0.1f + 0.2f ) ); iif( 1, 0.1f + 0.2f, 0.0 ); str( 0.1f + 0.2f )
print 0.1f + 0.2f, sin( 0.1f + 0.2f ), abs( 0.1f + 0.2f )
end scope
