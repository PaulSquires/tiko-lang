'' 'for each f as D' through D's constructor taking a 'zstring ptr' or 'wstring ptr': the
'' element's own characters where they are that kind -- a string's data (empty included), a
'' 'zstring * 6', a 'wstring * 6', a ustring's data -- written through by the constructor;
'' a 'string * 5', which holds no NUL, as a narrow copy written back after the call; a
'' 'wstring * 6' into a 'zstring ptr' narrowed; a narrow string into a 'wstring ptr' widened.
'' Over arrays and an iterator's strings, with 'exit for' and a defaulted second parameter.
'' fbc-modern 1.20 prints these six lines.
type FZ
    as string s
    declare constructor( byval p as zstring ptr )
end type
constructor FZ( byval p as zstring ptr )
    s = "z(" & *p & ")" & len( *p )
    if len( *p ) > 0 then p[0] = asc( "M" )
end constructor
type FW
    as string s
    declare constructor( byval p as wstring ptr )
end type
constructor FW( byval p as wstring ptr )
    s = "w(" & *p & ")" & len( *p )
end constructor
type FC
    as string s
    declare constructor( byval p as const zstring ptr, byval k as int32 = 7 )
end type
constructor FC( byval p as const zstring ptr, byval k as int32 = 7 )
    s = "c(" & *p & ")" & k
end constructor
type SIt
    as int32 i
    declare function IsValid( ) as boolean
    declare function Value( ) as string
    declare sub MoveNext( )
end type
function SIt.IsValid( ) as boolean
    return i < 2
end function
function SIt.Value( ) as string
    return "it" & i
end function
sub SIt.MoveNext( )
    i += 1
end sub
type Strs : as int32 u : declare function GetIterator( ) as SIt : end type
function Strs.GetIterator( ) as SIt : dim r as SIt : return r : end function
dim as string sa(2) = { "ab", "cde", "" }
dim as zstring * 6 za(1) = { "fg", "hij" }
dim as wstring * 6 wa(1) = { "kl", "mno" }
dim as string * 5 fa(1) = { "pq", "rst" }
dim as ustring ua(1) = { "uv", "wxy" }
dim as Strs ss
for each f as FZ in sa
    print f.s; " ";
next
print sa(0); sa(1)
for each f as FZ in za
    print f.s; " ";
    if f.s = "z(fg)2" then exit for
next
print za(0); za(1)
for each f as FZ in fa
    print f.s; " ";
next
print fa(0); fa(1)
for each f as FZ in wa
    print f.s; " ";
next
for each f as FZ in ss
    print f.s; " ";
next
print
for each f as FW in wa
    print f.s; " ";
next
for each f as FW in sa
    print f.s; " ";
next
for each f as FW in za
    print f.s; " ";
next
for each f as FW in fa
    print f.s; " ";
next
for each f as FW in ua
    print f.s; " ";
next
print
for each f as FC in sa
    print f.s; " ";
next
print
