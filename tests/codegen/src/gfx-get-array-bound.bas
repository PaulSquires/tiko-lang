'' GET into an array is bounded by the array's real extent (fbc issue #515). The compiler
'' passes the array's descriptor, as fbc does, and the bound runs from the array's start.
#include "fbgfx.bi"
ScreenRes 64, 64, 32, , fb.GFX_NULL
Open Cons For Output As #9
Line (0, 0)-(3, 10), &hFFAABBCC, BF
Type G
	b(-1 To 49) As Long
	guard As Long
End Type
Dim g As G
g.guard = &h12345678
Get (0, 0)-(3, 10), g.b
Print #9, "too small field: guard = &h"; Hex(g.guard)
Dim a(1 To 52) As Long
Get (0, 0)-(3, 10), a
Print #9, "exact fit: a(52) = &h"; Hex(a(52))
Type H
	b(1 To 52) As Long
	guard As Long
End Type
Dim h As H
h.guard = &h12345678
Get (0, 0)-(3, 10), h.b(2)
Print #9, "element 2 of exact fit: guard = &h"; Hex(h.guard); " b(2) ="; h.b(2)
Dim d() As Long
ReDim d(1 To 52)
Get (0, 0)-(3, 10), d
Print #9, "dynamic exact fit: d(52) = &h"; Hex(d(52))
ReDim d(1 To 51)
d(51) = 7
Get (0, 0)-(3, 10), d
Print #9, "dynamic too small: d(1) ="; d(1)
