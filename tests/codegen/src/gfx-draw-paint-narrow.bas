'' DRAW "P" on 8 and 16-bit surfaces.
#include "fbgfx.bi"
open cons for output as #9
screenres 32, 32, 8, , FB.GFX_NULL
draw "bm10,10 c14 r8 d8 l8 u8 bm12,12 p4,14"
print #9, "8 bits "; point( 9, 12 ); " "; point( 10, 12 ); " "; point( 11, 11 ); " "; point( 17, 17 ); " "; point( 18, 12 ); " "; point( 19, 12 )
dim as any ptr img = imagecreate( 32, 32, 0, 16 )
draw img, "bm10,10 c16777215 r8 d8 l8 u8 bm12,12 p16711680,16777215"
print #9, "16 bits "; hex( point( 9, 12, img ) ); " "; hex( point( 10, 12, img ) ); " "; _
    hex( point( 11, 11, img ) ); " "; hex( point( 17, 17, img ) ); " "; hex( point( 19, 12, img ) )
imagedestroy img
