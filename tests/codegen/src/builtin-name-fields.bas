'' A FIELD NAMED LIKE A BUILT-IN, written unqualified in a method (discussion #9 bug 4). fbc takes
'' the field; tiko set the RUNTIME error number for 'err = x' (a string one was TKO0994) and
'' refused 'len = 7', 'str &= ...' and 57 more as 'expected a statement'. Prints what
'' fbc-modern 1.20 prints.
type Parsed
    err as string
    declare sub Fail( byref m as const string )
end type
sub Parsed.Fail( byref m as const string )
    if err = "" then err = "Bad: " & m
end sub

type Base0
    err as integer
    len as integer
end type
type Kinds extends Base0
    str as string
    instr as integer
    input as integer
    open as integer
    threadcall as integer
    width as integer
    declare sub Run( )
end type
sub Kinds.Run( )
    err = 9 : len += 2
    str = "a" : str &= "b"
    instr = 3 : instr *= 4
    input = 5 : open = input + 1 : threadcall = open * 2
    width => 8
    print err, len, str, instr
    print input, open, threadcall, width
end sub

type NoField
    k as integer
    declare sub Run( )
end type
sub NoField.Run( )
    err = 4            '' no field: the runtime error number, as before
    print err
end sub

dim as Parsed p
p.Fail( "x" )
print p.err
dim as Kinds kk
kk.Run( )
print kk.err, kk.len, kk.str
err = 5
print err
dim as NoField nf
nf.Run( )
