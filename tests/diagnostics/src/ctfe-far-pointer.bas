'' A pointer moved past what the interpreter stores of its offset (32 bits, signed), then read
'' through: 4 GB on, the low half is 0 and the read used to give a( 0 )'s value.
function Far( byval n as integer ) as integer
    dim as integer a( 0 to 3 )
    a( 0 ) = 42
    dim as ubyte ptr q = cast( ubyte ptr, @a( 0 ) ) + n
    return *cast( integer ptr, q )
end function
'' Out and back again: fine while the offset fits.
function Back( byval n as integer ) as integer
    dim as integer a( 0 to 3 )
    a( 0 ) = 42
    dim as ubyte ptr q = cast( ubyte ptr, @a( 0 ) ) + n
    q -= n
    return *cast( integer ptr, q )
end function
const K1 = Far( &h100000000 )
const K2 = Far( -&h100000000 )
const K3 = Back( &h80000000ll )
const K4 = Back( -&h80000001ll )
const K5 = Far( 32 )
const OK1 = Back( &h7FFFFFFF )
const OK2 = Back( -&h80000000ll )
const OK3 = Far( 0 )
print K1, K2, K3, K4, K5, OK1, OK2, OK3
