'' strict-header.bi -- included by strict.tiko, and NOT #strict itself: its conversions stay silent.
sub HeaderHalf( byval d as float64 )
    dim as int32 n = d
    dim as boolean b = n
    print n, b
end sub
