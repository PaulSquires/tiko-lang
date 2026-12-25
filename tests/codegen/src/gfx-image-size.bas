'' IMAGECREATE sizes that do not fit the header's 32-bit pitch and size.
#include "fbgfx.bi"
open cons for output as #9
screenres 32, 32, 32, , FB.GFX_NULL
print #9, "wrapping pitch "; imagecreate( &h40000001, 1, 0, 32 ) = 0
print #9, "wrapping total "; imagecreate( 65536, 65536, 0, 32 ) = 0
print #9, "one byte a pixel "; imagecreate( 65536, 65536, 0, 8 ) = 0
print #9, "an ordinary one "; imagecreate( 3, 2, 0, 32 ) <> 0
