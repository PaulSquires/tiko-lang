'' QB's vsync wait -- out of a retrace, then into the next -- returns (fbc issue #528): the
'' emulated 3DA bit 3 alternates, where gfxlib2's is always set and the first WAIT never ends.
#include "fbgfx.bi"
ScreenRes 32, 32, 8, , fb.GFX_NULL
Open Cons For Output As #9
WAIT &H3DA, 8, 8
WAIT &H3DA, 8
Do While Inp(&H3DA) And 8 : Loop
Do Until Inp(&H3DA) And 8 : Loop
Print #9, "3DA:"; Inp(&H3DA); Inp(&H3DA)
