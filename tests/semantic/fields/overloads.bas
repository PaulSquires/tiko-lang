'' overloads.bas -- RFC 0020: which ordinary overload a field of each kind reaches.
''
'' visitfields( x, v ) resolves each v.Visit( "name", x.field ) by the ordinary rules (F3), so
'' a visitor author gets whatever these rules give. Plain FreeBASIC, so fbc 1.20 is the oracle.
'' visitor.tiko found that a STRING field reaches 'byref as const zstring' when both string
'' overloads exist, and a ZSTRING * N field reaches 'byref as const string'. This pins it.

enum Colour
    RED = 1
    GREEN = 2
end enum

type Thing
    as integer n
end type

type V
    as integer unused_
    declare sub Visit( byval nm as string, byref x as const string )
    declare sub Visit( byval nm as string, byref x as const zstring )
    declare sub Visit( byval nm as string, byref x as const long )
    declare sub Visit( byval nm as string, byref x as const Colour )
    declare sub Visit( byval nm as string, byval p as const any ptr )
end type
sub V.Visit( byval nm as string, byref x as const string )
    print nm; " -> const string"
end sub
sub V.Visit( byval nm as string, byref x as const zstring )
    print nm; " -> const zstring"
end sub
sub V.Visit( byval nm as string, byref x as const long )
    print nm; " -> const long"
end sub
sub V.Visit( byval nm as string, byref x as const Colour )
    print nm; " -> const Colour"
end sub
sub V.Visit( byval nm as string, byval p as const any ptr )
    print nm; " -> const any ptr"
end sub

'' only the string overload: does a zstring * N still reach it?
type S1
    as integer unused_
    declare sub Visit( byval nm as string, byref x as const string )
end type
sub S1.Visit( byval nm as string, byref x as const string )
    print nm; " -> const string (only overload)"
end sub

'' only the zstring overload: does a STRING still reach it?
type Z1
    as integer unused_
    declare sub Visit( byval nm as string, byref x as const zstring )
end type
sub Z1.Visit( byval nm as string, byref x as const zstring )
    print nm; " -> const zstring (only overload)"
end sub

'' BYVAL: a short widens to long (a byref, even const, does not: fbc error 58, TKO0698)
type W
    as integer unused_
    declare sub Visit( byval nm as string, byval x as long )
end type
sub W.Visit( byval nm as string, byval x as long )
    print nm; " -> byval long"
end sub

type Rec
    as string s
    as zstring * 8 z
    as long l
    as short sh
    as Colour c
    as Thing ptr p
end type

dim as Rec r
r.s = "a" : r.z = "b"
dim as V vv
vv.Visit( "string", r.s )
vv.Visit( "zstring*8", r.z )
vv.Visit( "long", r.l )
vv.Visit( "enum", r.c )
vv.Visit( "Thing ptr", r.p )
dim as S1 ss
ss.Visit( "zstring*8", r.z )
ss.Visit( "string", r.s )
dim as Z1 zz
zz.Visit( "string", r.s )
zz.Visit( "zstring*8", r.z )
dim as W ww
ww.Visit( "short", r.sh )
