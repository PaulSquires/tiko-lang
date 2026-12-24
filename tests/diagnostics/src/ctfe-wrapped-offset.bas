'' An offset within 'n' bytes of 2^63: offset + n wraps below zero, so a bounds check that adds
'' lets it through and the compiler writes in front of its own buffer.
type Big
    as ubyte b( 0 to 65535 )
end type
function Wr( byval n as integer ) as integer
    dim as integer a( 0 to 3 )
    a( n ) = &h4141414141414141
    return 0
end function
function Rd( byval n as integer ) as integer
    dim as integer a( 0 to 3 )
    return a( n )
end function
function WrBig( byval n as integer ) as integer
    dim as Big a( 0 to 1 ), v
    a( n ) = v
    return 0
end function
function RdBig( byval n as integer ) as integer
    dim as Big a( 0 to 1 ), v
    v = a( n )
    return v.b( 0 )
end function
function LastOk( byval n as integer ) as integer
    dim as integer a( 0 to 3 )
    a( n ) = 7
    return a( n )
end function
const K1 = Wr( &h0FFFFFFFFFFFFFFF )
const K2 = Rd( &h0FFFFFFFFFFFFFFF )
const K3 = WrBig( &h00007FFFFFFFFFFF )
const K4 = RdBig( &h00007FFFFFFFFFFF )
const K5 = Wr( 4 )
const K6 = Wr( -1 )
const OK = LastOk( 3 )
print K1, K2, K3, K4, K5, K6, OK
