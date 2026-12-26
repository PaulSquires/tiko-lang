type Z8 as zstring * 8
dim shared as Z8 z
dim shared as Z8 ptr ok1 = @z
dim shared as typeof( zstring * 8 ) ptr ok2 = @z
dim a1 as zstring * 8 ptr
dim as wstring * 8 ptr a2
dim shared a3 as string * 8 ptr
static a4 as zstring * 8 const ptr
extern a5 as zstring * 8 ptr
type P1 as zstring * 8 ptr
declare sub b1( byval a as zstring * 8 ptr )
declare function b2( ) as zstring * 8 ptr
type T
    f as wstring * 8 ptr
end type
print sizeof( zstring * 8 ptr )
print cast( zstring * 8 ptr, @z )
