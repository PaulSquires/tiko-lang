type T : x as long : end type
type V : n as long : declare operator cast( ) as long : end type
operator V.cast( ) as long : return n : end operator
enum E : e1 = 65 : end enum
dim t1 as T, v1 as V, en as E = e1, s as string = "abc", l as long, d as double
dim w8 as wstring * 8 = "b", z8 as zstring * 8 = "a", p as any ptr, pz as zstring ptr = @z8, pl as long ptr = @l
print ( -v1 ).n
print ( l ).n
swap s, w8
swap z8, w8
print pl[ s ]
l = peek( long, s )
l = peek( long, v1 )
poke long, t1, 5
poke string, @s, en
s = en
print dylibsymbol( p, t1 )
print atan2( t1, t1 )
print name( t1, "a" )
z8 = 5
( z8 ) = 5
*@z8 = 5
( *pz ) = t1
