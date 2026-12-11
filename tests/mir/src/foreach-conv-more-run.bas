'' 'for each x as D' building D the way 'dim as D x = element' does, where the binding was
'' TKO1352: the element's 'operator cast' (to a number, a string, a UDT owning a string); a
'' constructor taking a string by value (from a string, a 'zstring * 4', an iterator's
'' string, the element's string cast -- and never lending it the element, which it writes),
'' or a UDT by value (a copy destroyed after the call, a plain record, a base part); a
'' constructor taking by reference a base part or a string (a temporary copied back into a
'' fixed element); a var-len string from 'zstring * 8' and 'wstring * 8'. Over arrays and
'' iterators, with 'exit for'. fbc-modern 1.20 prints these twelve lines.
type Tag
    as string t
end type
type Src
    as int32 n
    declare operator cast( ) as int32
    declare operator cast( ) as string
    declare operator cast( ) as Tag
end type
operator Src.cast( ) as int32
    return n * 3
end operator
operator Src.cast( ) as string
    return "s" & n
end operator
operator Src.cast( ) as Tag
    dim as Tag r
    r.t = "tag" & n
    return r
end operator
type Named
    as string nm
    declare constructor( byval s as string )
end type
constructor Named( byval s as string )
    nm = "[" & s & "]"
    s = "x"
end constructor
type Inner
    as string t
    as int32 k
    declare destructor( )
end type
dim shared as int32 dtors
destructor Inner( )
    dtors += 1
end destructor
type Outer
    as int32 z
    declare constructor( byval i as Inner )
end type
constructor Outer( byval i as Inner )
    z = len( i.t ) * 10 + i.k
    i.t = "x"
end constructor
type Pt
    as int32 x, y
end type
type ByPt
    as int32 s
    declare constructor( byval p as Pt )
end type
constructor ByPt( byval p as Pt )
    s = p.x * 100 + p.y
end constructor
type Animal
    as string nm
    as int32 legs
end type
type Dog extends Animal
    as int32 tail
end type
type Desc
    as string d
    declare constructor( byval a as Animal )
end type
constructor Desc( byval a as Animal )
    d = a.nm & ":" & a.legs
    a.nm = "zz"
end constructor
type RefA
    as string s
    declare constructor( byref a as Animal )
end type
constructor RefA( byref a as Animal )
    s = "<" & a.nm & ">"
    a.nm = a.nm & "!"
end constructor
type RefS
    as string s
    declare constructor( byref t as string )
end type
constructor RefS( byref t as string )
    s = "(" & t & ")"
    t = "mod"
end constructor
type SIt
    as int32 i
    declare function IsValid( ) as boolean
    declare function Value( ) as string
    declare sub MoveNext( )
end type
function SIt.IsValid( ) as boolean
    return i < 3
end function
function SIt.Value( ) as string
    return "v" & i
end function
sub SIt.MoveNext( )
    i += 1
end sub
type Strs : as int32 u : declare function GetIterator( ) as SIt : end type
function Strs.GetIterator( ) as SIt : dim r as SIt : return r : end function
dim shared as Src arrS(2)
type CIt
    as int32 i
    declare function IsValid( ) as boolean
    declare function Value( ) byref as Src
    declare sub MoveNext( )
end type
function CIt.IsValid( ) as boolean
    return i < 3
end function
function CIt.Value( ) byref as Src
    return arrS(i)
end function
sub CIt.MoveNext( )
    i += 1
end sub
type Srcs : as int32 u : declare function GetIterator( ) as CIt : end type
function Srcs.GetIterator( ) as CIt : dim r as CIt : return r : end function

arrS(0).n = 1 : arrS(1).n = 2 : arrS(2).n = 3
dim as Srcs cs
for each l as int32 in arrS
    print l;
next
for each d as float64 in cs
    print d;
next
print
for each s as string in arrS
    print s; " ";
    if s = "s2" then exit for
next
for each s as string in cs
    print s; " ";
next
print
for each t as Tag in arrS
    print t.t; " ";
next
for each t as Tag in cs
    print t.t; " ";
    if t.t = "tag2" then exit for
next
print
for each n as Named in arrS
    print n.nm;
next
print
dim as string words(1) = { "a", "bc" }
for each n as Named in words
    print n.nm;
next
print " "; words(0); words(1)
dim as zstring * 4 zs(1) = { "zz", "y" }
for each n as Named in zs
    print n.nm;
next
dim as Strs ss
for each n as Named in ss
    print n.nm;
next
print
dim as Inner ins(1)
ins(0).t = "abc" : ins(0).k = 1 : ins(1).t = "de" : ins(1).k = 2
for each o as Outer in ins
    print o.z;
next
print " "; ins(0).t; ins(1).t; dtors
dim as Pt pts(1)
pts(0).x = 1 : pts(0).y = 2 : pts(1).x = 3 : pts(1).y = 4
for each b as ByPt in pts
    print b.s;
next
print
dim as Dog dogs(1)
dogs(0).nm = "rex" : dogs(0).legs = 4 : dogs(1).nm = "fido" : dogs(1).legs = 3
for each d as Desc in dogs
    print d.d; " ";
next
print dogs(0).nm; dogs(1).nm
for each r as RefA in dogs
    print r.s;
next
print " "; dogs(0).nm; dogs(1).nm
dim as zstring * 8 zf(1) = { "fix", "ed" }
for each r as RefS in zf
    print r.s;
next
print " "; zf(0); zf(1)
for each s as string in zf
    print s; len(s);
next
dim as wstring * 8 wf(1) = { "wfix", "ed" }
for each s as string in wf
    print s; len(s);
next
print
