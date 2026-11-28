'' generic-const-write.bas -- see ../generic-const-write.test
type Box( of T )
    as T v
end type
sub W( byref a as const Box( of long ) )
    a.v = 3
end sub
dim as Box( of long ) b
W( b )
