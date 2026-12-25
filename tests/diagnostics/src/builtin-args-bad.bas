type T : x as long : end type
type V : n as long : declare operator cast( ) as long : end type
operator V.cast( ) as long : return n : end operator
enum E : e1 = 65 : end enum
dim t1 as T, v1 as V, en as E = e1, s as string = "abc", l as long, d as double
dim w8 as wstring * 8 = "b", z8 as zstring * 8 = "a", p as any ptr, pz as zstring ptr = @z8, pl as long ptr = @l
deallocate( s )
deallocate( l )
deallocate( t1 )
print left( "abc", s )
print right( "abc", t1 )
print mid( "abc", s )
print space( t1 )
print string( 2, pz )
print bit( t1, 1 )
print bit( v1, 1 )
print bitset( 1, t1 )
draw 5
draw t1
draw string ( 1, 1 ), 5
print instr( "a", any t1 )
print instrrev( "a", any 5 )
mid( s, 1 ) = en
mid( s, 1 ) = 5
