'' visitfields-nofields.bas -- see ../visitfields-nofields.test
type S
    as long a
end type
type Pr
    as integer z
    declare sub Visit( byval nm as string, byref x as const long )
end type
sub Pr.Visit( byval nm as string, byref x as const long )
end sub
dim as S v1
dim as Pr p
visitfields( v1, p )
