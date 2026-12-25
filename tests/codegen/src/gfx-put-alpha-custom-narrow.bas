'' PUT with ALPHA, ALPHA n and CUSTOM into images of 8 and 16 bits a pixel. The images are the
'' last things in their blocks, so a routine that writes four bytes a pixel runs past them.
#include "fbgfx.bi"
open cons for output as #9
screenres 32, 32, 8, , FB.GFX_NULL

function Row( byval target as any ptr, byval y as integer, byval n as integer ) as string
    dim as string r
    for x as integer = 0 to n - 1
        r &= " " & hex( point( x, y, target ) )
    next
    return r
end function

function Sum( byval s as ulong, byval d as ulong, byval p as any ptr ) as ulong
    return s + d + *cptr( ulong ptr, p )
end function

dim as ulong three = 3
for depth as integer = 8 to 16 step 8
    dim as any ptr src = imagecreate( 4, 1, 9, depth )
    if depth = 16 then line src, ( 0, 0 )-( 3, 0 ), rgb( 255, 0, 0 )
    if depth = 8 then pset src, ( 1, 0 ), 0
    for mode as integer = 0 to 2
        '' 12 wide: 4 pixels at the end of the row, then a row that must stay as it was
        dim as any ptr dst = imagecreate( 12, 2, iif( depth = 8, 5, rgb( 0, 0, 255 ) ), depth )
        select case mode
        case 0 : put dst, ( 4, 0 ), src, alpha
        case 1 : put dst, ( 4, 0 ), src, alpha, 255
        case 2 : put dst, ( 4, 0 ), src, custom, @Sum, @three
        end select
        print #9, depth; mode; ":"; Row( dst, 0, 12 ); " |"; Row( dst, 1, 12 )
        imagedestroy dst
    next
    imagedestroy src
next

'' The whole of a 32 x 32 image: the last row used to run 96 bytes past it.
dim as any ptr a = imagecreate( 32, 32, 1, 8 ), b = imagecreate( 32, 32, 2, 8 )
for i as integer = 1 to 50
    put a, ( 0, 0 ), b, alpha
    put a, ( 0, 0 ), b, alpha, 128
    put a, ( 0, 0 ), b, custom, @Sum, @three
next
dim as any ptr c = imagecreate( 32, 32, 3, 8 )
print #9, "whole "; point( 31, 31, a ); " "; point( 0, 0, c )
imagedestroy c : imagedestroy b : imagedestroy a
