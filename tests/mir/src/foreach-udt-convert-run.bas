'' 'for each x as D' where D is a UDT the element is not: a BASE takes a derived element as
'' 'dim as Base b = derived' does, and a one-parameter constructor builds D from the element.
'' Over an array and an iterator, a byval and a byref Value( ), a byref constructor parameter
'' and a converted one. Each D is destroyed with its iteration ('exit for' too), the sliced
'' copy dispatches as the base, and its string is its own. tiko refused all of it (TKO1352);
'' fbc-modern 1.20 prints these eight lines.
type Box
    as int32 v
    declare constructor( byval n as int32 )
    declare destructor( )
end type
dim shared as int32 boxes
constructor Box( byval n as int32 )
    v = n * 10 : boxes += 1
end constructor
destructor Box( )
    boxes -= 1
end destructor
type Pt
    as int32 x, y
end type
type PBox
    as int32 s
    declare constructor( byref p as Pt )
end type
constructor PBox( byref p as Pt )
    s = p.x + p.y
end constructor
type DBox
    as float64 d
    declare constructor( byval x as float64 )
end type
constructor DBox( byval x as float64 )
    d = x / 4
end constructor
type Animal extends object
    as string nm
    as int32 legs
    declare virtual function Speak( ) as string
end type
function Animal.Speak( ) as string
    return "..."
end function
type Dog extends Animal
    as int32 tail
    declare function Speak( ) as string override
end type
function Dog.Speak( ) as string
    return "woof"
end function
type LIt
    as int32 i
    declare function IsValid( ) as boolean
    declare function Value( ) as int32
    declare sub MoveNext( )
end type
function LIt.IsValid( ) as boolean
    return i < 3
end function
function LIt.Value( ) as int32
    return i + 1
end function
sub LIt.MoveNext( )
    i += 1
end sub
type Longs : as int32 u : declare function GetIterator( ) as LIt : end type
function Longs.GetIterator( ) as LIt : dim r as LIt : return r : end function
dim shared as Dog kennel(1)
type DIt
    as int32 i
    declare function IsValid( ) as boolean
    declare function Value( ) as Dog
    declare sub MoveNext( )
end type
function DIt.IsValid( ) as boolean
    return i < 2
end function
function DIt.Value( ) as Dog
    return kennel(i)
end function
sub DIt.MoveNext( )
    i += 1
end sub
type Dogs : as int32 u : declare function GetIterator( ) as DIt : end type
function Dogs.GetIterator( ) as DIt : dim r as DIt : return r : end function
type RIt
    as int32 i
    declare function IsValid( ) as boolean
    declare function Value( ) byref as Dog
    declare sub MoveNext( )
end type
function RIt.IsValid( ) as boolean
    return i < 2
end function
function RIt.Value( ) byref as Dog
    return kennel(i)
end function
sub RIt.MoveNext( )
    i += 1
end sub
type RDogs : as int32 u : declare function GetIterator( ) as RIt : end type
function RDogs.GetIterator( ) as RIt : dim r as RIt : return r : end function
dim as int32 arr(2) = { 1, 2, 3 }
kennel(0).nm = "rex" : kennel(0).legs = 4
kennel(1).nm = "fido" : kennel(1).legs = 3
for each b as Box in arr
    print b.v;
next
print " live"; boxes
for each b as Box in arr
    if b.v = 20 then exit for
    print b.v;
next
print " live"; boxes
dim as Longs ls
for each b as Box in ls
    print b.v;
next
print " live"; boxes
for each d as DBox in arr
    print d.d;
next
print
dim as Pt pts(1)
pts(0).x = 1 : pts(0).y = 2 : pts(1).x = 3 : pts(1).y = 4
for each q as PBox in pts
    print q.s;
next
print
for each a as Animal in kennel
    print a.nm; a.legs; " "; a.Speak( );
next
print
dim as Dogs ds
for each a as Animal in ds
    print a.nm; a.legs; " "; a.Speak( );
next
print
dim as RDogs rd
for each a as Animal in rd
    a.nm = "x"
    print a.nm; a.legs; " "; a.Speak( );
next
print kennel(0).nm; kennel(1).nm
