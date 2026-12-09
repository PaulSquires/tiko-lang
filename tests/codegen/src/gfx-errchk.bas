'' Under -e a failed GET stops the program with the error it recorded, as fbc's does (its C:
'' 'if( vr == 0 ) goto ok; fb_ErrorThrowAt( ... )'). The array has 51 of the 52 LONGs the
'' 4 x 11 image needs (fbc issue #515), so GET refuses it with error 1.
#include "fbgfx.bi"
ScreenRes 64, 64, 32, , fb.GFX_NULL
Open Cons For Output As #9
Dim a(1 To 51) As Long
Print #9, "before"
Get (0, 0)-(3, 10), a
Print #9, "after"
