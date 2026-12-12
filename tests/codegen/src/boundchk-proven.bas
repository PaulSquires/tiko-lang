'' Every subscript here is provably inside its bounds, so at -O2 the inline -exx check
'' folds away and no runtime check is called (boundchk-inline-asm.test). The array is
'' SHARED and the sum is printed, so neither the loop nor the array is optimised out.
dim shared as integer a( 0 to 255 )
dim shared as integer b( 1 to 16 )

function total( ) as integer
    dim as integer s = 0
    for i as integer = 0 to 255
        s += a( i )
    next
    for i as integer = 1 to 16
        s += b( i )
    next
    return s
end function

for i as integer = 0 to 255
    a( i ) = i and 7
next
print total( )
