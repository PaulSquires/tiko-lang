'' BLOAD of BSAVE's own format (first byte FE) into an image.
#include "fbgfx.bi"
open cons for output as #9
screenres 32, 32, 32, , FB.GFX_NULL
const F = "gfx-bload-image.tmp"

'' A file holding n bytes: the image's own first bytes, then &h55.
sub Make( byval img as any ptr, byval have as integer, byval n as integer, byval wide as long = 0 )
    dim as ubyte b( 0 to n - 1 )
    for i as integer = 0 to n - 1
        b( i ) = iif( i < have, cptr( ubyte ptr, img )[i], &h55 )
    next
    if wide <> 0 then *cptr( long ptr, @b( 8 ) ) = wide
    bsave F, @b( 0 ), n
end sub

dim as any ptr img = imagecreate( 4, 4, 0, 32 )
dim as long size
imageinfo img, , , , , , size

Make img, size, size
print #9, "same size"; bload( F, img )

Make img, size, size + 4096
print #9, "longer than the image"; bload( F, img )

Make img, 32, size, 1000
print #9, "a wider header"; bload( F, img );
dim as long w, h
imageinfo img, w, h
print #9, " still"; w; h
kill F
