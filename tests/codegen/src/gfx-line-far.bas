'' LINE to points far outside the image.
#include "fbgfx.bi"
open cons for output as #9
screenres 64, 64, 8, , FB.GFX_NULL

'' Draws into a 40 x 40 view of the screen and counts what is outside it.
dim as integer outside = 0, inside = 0
dim as ulongint seed = 12345
function Rnd64( byref s as ulongint, byval n as longint ) as longint
    s = s * 6364136223846793005ull + 1442695040888963407ull
    return (s shr 33) mod n
end function

view screen ( 12, 12 )-( 51, 51 )
for i as integer = 1 to 20000
    dim as longint reach = 1000000ll * (1 + Rnd64( seed, 1000 ))
    dim as long x1 = 12 + Rnd64( seed, 40 ), y1 = 12 + Rnd64( seed, 40 )
    dim as long x2 = Rnd64( seed, reach * 2 + 1 ) - reach, y2 = Rnd64( seed, reach * 2 + 1 ) - reach
    line ( x1, y1 )-( x2, y2 ), 7
next
view screen
for y as integer = 0 to 63
    for x as integer = 0 to 63
        if point( x, y ) <> 0 then
            if (x < 12) orelse (x > 51) orelse (y < 12) orelse (y > 51) then outside += 1 else inside += 1
        end if
    next
next
print #9, "outside"; outside; " some inside "; inside > 0

'' 45 degrees, from corner to far away, still goes through the pixels it did.
cls
line ( 0, 0 )-( 2000000000, 2000000000 ), 5
print #9, "diagonal"; " "; point( 0, 0 ); " "; point( 31, 31 ); " "; point( 63, 63 ); " "; point( 63, 62 )
cls
line ( 0, 0 )-( 2000000000, 1000000000 ), 5
print #9, "flat"; " "; point( 0, 0 ); " "; point( 62, 31 ); " "; point( 31, 62 )
