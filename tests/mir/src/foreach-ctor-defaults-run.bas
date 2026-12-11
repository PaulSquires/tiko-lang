'' 'for each x as D' through a constructor whose later parameters take their defaults, as a
'' call fills them: a byval scalar first parameter (converted, 'longint' from int32) and a
'' byref UDT one with a byval float64 and a byref string default after it, over an array and
'' an iterator; constructor/destructor balance. tiko refused all of it (TKO1352); fbc-modern
'' 1.20 prints these four lines.
type Two
    as int32 v
    declare constructor( byval a as int32, byval b as int32 = 5 )
    declare destructor( )
end type
dim shared as int32 live
constructor Two( byval a as int32, byval b as int32 = 5 )
    v = a + b : live += 1
end constructor
destructor Two( )
    live -= 1
end destructor
type Pt
    as int32 x, y
end type
type Three
    as float64 s
    as string tag
    declare constructor( byref p as Pt, byval k as float64 = 0.5, byref t as string = "pt" )
end type
constructor Three( byref p as Pt, byval k as float64 = 0.5, byref t as string = "pt" )
    s = (p.x + p.y) * k : tag = t
end constructor
type Sh
    as int16 w
    declare constructor( byval a as int64, byval b as int16 = -1 )
end type
constructor Sh( byval a as int64, byval b as int16 = -1 )
    w = a * b
end constructor
type LIt
    as int32 i
    declare function IsValid( ) as boolean
    declare function Value( ) as int32
    declare sub MoveNext( )
end type
function LIt.IsValid( ) as boolean
    return i < 2
end function
function LIt.Value( ) as int32
    return i + 7
end function
sub LIt.MoveNext( )
    i += 1
end sub
type Longs : as int32 u : declare function GetIterator( ) as LIt : end type
function Longs.GetIterator( ) as LIt : dim r as LIt : return r : end function
dim as int32 arr(1) = { 1, 2 }
for each t as Two in arr
    print t.v;
next
print " live"; live
dim as Longs ls
for each t as Two in ls
    print t.v;
next
print " live"; live
dim as Pt pts(1)
pts(0).x = 1 : pts(0).y = 2 : pts(1).x = 3 : pts(1).y = 4
for each q as Three in pts
    print q.s; " "; q.tag;
next
print
dim as int32 sarr(1) = { 3, 4 }
for each h as Sh in sarr
    print h.w;
next
print
