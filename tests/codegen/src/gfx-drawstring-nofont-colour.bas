'' DRAW STRING without a font draws in the COLOUR whatever the method (fbc issue #522):
'' fbc draws ', 5, , add, 9' in colour 9 and ', rgb(255,0,0), , alpha, 128' in the alpha value.
#include "fbgfx.bi"
ScreenRes 16, 16, 8, , fb.GFX_NULL
Open Cons For Output As #9
Draw String (0, 0), "A", 5, , Add, 9
Dim As Integer x, y, c
For y = 0 To 7
	For x = 0 To 7
		If Point(x, y) <> 0 Then c = Point(x, y)
	Next
Next
Print #9, "8-bit, colour 5 with ADD, 9: drawn in colour"; c
ScreenRes 16, 16, 32, , fb.GFX_NULL
Draw String (0, 0), "A", RGB(255, 0, 0), , Alpha, 128
Dim As Integer n
For y = 0 To 7
	For x = 0 To 7
		If (Point(x, y) And &hFFFFFF) = &hFF0000 Then n += 1
	Next
Next
Print #9, "32-bit, red with ALPHA, 128: red pixels"; n
