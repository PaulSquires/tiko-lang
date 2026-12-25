type ul : as long x : declare operator cast( ) as long : end type
type ub : as long x : declare operator cast( ) as boolean : end type
type us : as long x : declare operator cast( ) as string : end type
enum EE : e1 = 1 : end enum
type ue : as long x : declare operator cast( ) as EE : end type
dim as ul n
dim as ub b
dim as us t
dim as ue e
dim as zstring * 8 z = "a"
dim as long l
print dir( "a", n )
print hex( 3, n )
print woct( 3, n )
print dir( "a", 16, z )
print dir( , 16 )
print chr( 65, n )
name t, "a"
name "a", t
dim as long ptr p = new long[ b ]
p = new long[ e ]
print left( "abc", e )
print space( e )
width t
width @l
