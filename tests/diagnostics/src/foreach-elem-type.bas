'' 'for each x as T in seq' takes the element as 'dim as T x = element' would. A type that
'' does not convert is TKO1350 (it was stored bit for bit: 'as Pt' over int32s gave e.x = 7),
'' a byref one that differs TKO1351, and a constructor the loop cannot call -- one taking a
'' UDT by value -- TKO1352.
'' fbc-modern 1.20 takes the first three silently, refuses the fourth (error 24) and converts
'' the fifth. 'dim' refuses the first four here. A constructor taking the element as a scalar
'' or by reference converts, later parameters defaulted: 'as Box' and 'as Two' are accepted.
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

for each e1 as Pt in a : next
for each e2 as string in a : next
for each e3 as int32 in bag : next
for each byref e4 as float64 in a : next
for each e5 as Wrap in bag : next

'' Accepted: a number, a same-width integer by reference, the element's own type, a constructor.
for each f1 as float64 in a : next
for each byref f2 as uint32 in a : next
for each f3 as Pt in bag : next
for each f4 as Box in a : next
for each f5 as Two in a : next
