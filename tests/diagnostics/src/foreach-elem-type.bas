'' 'for each x as T in seq' takes the element as 'dim as T x = element' would. A type that
'' does not convert is TKO1350 (it was stored bit for bit: 'as Pt' over int32s gave e.x = 7),
'' and a byref one that differs TKO1351. A zstring pointer is no string to 'dim' (fbc's error
'' 24), and a ustring no 'zstring ptr' constructor argument (TKO0806), so both TKO1350 too.
'' TKO1352 -- a conversion 'dim' makes and the loop has no path for -- has no shape left.
'' fbc-modern 1.20 takes the first three silently, refuses the fourth (error 24), crashes on
'' the fifth and prints nothing for the sixth. 'dim' refuses all six here. Constructors taking
'' the element -- a scalar, by reference, a UDT copy, a UDT the element casts to (fbc 8 15),
'' a 'zstring ptr' to a string's characters (fbc 2 3) -- convert: 'as Box', 'as Two',
'' 'as Wrap', 'as FromOther' and 'as FromZ' are accepted.
type Pt
    as int32 x, y
end type
type Box
    as int32 v
    declare constructor( byval n as int32 )
end type
constructor Box( byval n as int32 )
    v = n
end constructor
type Two
    as int32 v
    declare constructor( byval a as int32, byval b as int32 = 5 )
end type
constructor Two( byval a as int32, byval b as int32 = 5 )
    v = a + b
end constructor
type Wrap
    as int32 s
    declare constructor( byval p as Pt )
end type
constructor Wrap( byval p as Pt )
    s = p.x
end constructor
type Other
    as int32 v
end type
type Caster
    as int32 n
    declare operator cast( ) as Other
end type
operator Caster.cast( ) as Other
    dim as Other o
    o.v = n
    return o
end operator
type FromOther
    as int32 k
    declare constructor( byval o as Other )
end type
constructor FromOther( byval o as Other )
    k = o.v
end constructor
type FromZ
    as int32 n
    declare constructor( byval p as zstring ptr )
end type
constructor FromZ( byval p as zstring ptr )
    n = len( *p )
end constructor
type PtIt
    as int32 i
    declare function IsValid( ) as boolean
    declare function Value( ) as Pt
    declare sub MoveNext( )
end type
function PtIt.IsValid( ) as boolean
    return this.i < 2
end function
function PtIt.Value( ) as Pt
    dim as Pt p
    return p
end function
sub PtIt.MoveNext( )
    this.i += 1
end sub
type PtBag : as int32 u : declare function GetIterator( ) as PtIt : end type
function PtBag.GetIterator( ) as PtIt : dim r as PtIt : return r : end function

dim as int32 a(1) = {7, 8}
dim as PtBag bag
dim as Caster cst(1)
dim as zstring ptr zps(1)
dim as string strs(1)
dim as ustring ustrs(1)

for each e1 as Pt in a : next
for each e2 as string in a : next
for each e3 as int32 in bag : next
for each byref e4 as float64 in a : next
for each e5 as FromZ in ustrs : next
for each e6 as string in zps : next

'' Accepted: a number, a same-width integer by reference, the element's own type, constructors.
for each f1 as float64 in a : next
for each byref f2 as uint32 in a : next
for each f3 as Pt in bag : next
for each f4 as Box in a : next
for each f5 as Two in a : next
for each f6 as Wrap in bag : next
for each f7 as FromOther in cst : next
for each f8 as FromZ in strs : next
