'' A brace list building each element through a 'zstring ptr' constructor: a 'string * 5'
'' element, which holds no NUL, is passed as a terminated copy written back right after each
'' call, so the second constructor sees the first one's write; a 'zstring * 6' is passed
'' itself. FZ has a default constructor, without which fbc-modern 1.20 refuses the list (183).
'' fbc-modern 1.20 prints these two lines.
type FZ
    as string s
    declare constructor( byval p as zstring ptr )
    declare constructor( )
end type
constructor FZ( )
    s = "d"
end constructor
constructor FZ( byval p as zstring ptr )
    s = "z(" & *p & ")"
    p[0] = p[0] + 1
end constructor
dim as string * 5 fa(1) = { "pq", "rs" }
dim as FZ arr(1) = { fa(0), fa(0) }
print arr(0).s; arr(1).s; " "; fa(0)
dim as zstring * 6 za = "ab"
dim as FZ zr(1) = { za, za }
print zr(0).s; zr(1).s; " "; za
