'' PRINT USING OF A RECORD THAT CASTS 'byref as zstring' OR 'byref as wstring' prints its text. fbc 1.10.1
'' and 1.20 print the same; TKO0938 here.
type Z : t as zstring * 8 : declare operator cast( ) byref as zstring : end type
operator Z.cast( ) byref as zstring : return t : end operator
type W : t as wstring * 8 : declare operator cast( ) byref as wstring : end type
operator W.cast( ) byref as wstring : return t : end operator
type B : t as zstring * 8 : declare operator cast( ) byref as zstring : declare operator cast( ) as double : end type
operator B.cast( ) byref as zstring : return t : end operator
operator B.cast( ) as double : return 2.5 : end operator
dim a as Z, b_ as W, c as B, e as Z
a.t = "abc" : b_.t = "wide" : c.t = "both"
print using "&"; a
print using "[&] ## &"; a; 5; "z"
print using "!\ \|"; a; a
open "using-char-cast.txt" for output as #1
print #1, using "&"; b_
print #1, using "[&] ! &"; b_; b_; a
close #1
dim ln as string
open "using-char-cast.txt" for input as #1
line input #1, ln : print ln : line input #1, ln : print ln
close #1
kill "using-char-cast.txt"
print using "[&]"; e
print using "#.#"; c
const F = "&|" : print using F; a
dim g as string = "&;" : print using g; a; e
print using "_#&"; a
