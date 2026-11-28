'' visitfields-novisit.bas -- see ../visitfields-novisit.test
type S
    derive fields
    as long a
    as double b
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
