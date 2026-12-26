'' WRITE of a record casting 'byref as zstring' or 'byref as wstring', or to a string: fbc 1.10.1 and
'' 1.20 write the text. tiko read the characters as a string's descriptor.
type Z : t as zstring * 8 : declare operator cast( ) byref as zstring : end type
operator Z.cast( ) byref as zstring : return t : end operator
type W : t as wstring * 8 : declare operator cast( ) byref as wstring : end type
operator W.cast( ) byref as wstring : return t : end operator
type S : t as string : declare operator cast( ) as string : end type
operator S.cast( ) as string : return t : end operator
type E extends Z : n as long : end type
dim a as Z, b as W, c as S, x as E, m( 1 ) as Z
a.t = "abc" : b.t = "wide" : c.t = "str" : x.t = "ext" : m( 1 ).t = "el"
function fz( byref v as Z ) as Z : return v : end function
write a
write 1, a, "x"
write c, m( 1 ), m( 0 ), fz( a )
open "write-zstring-cast.txt" for output as #1
write #1, a, b, c
close #1
dim l as string
open "write-zstring-cast.txt" for input as #1
line input #1, l
close #1
kill "write-zstring-cast.txt"
print l
