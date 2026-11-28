'' visitfields-expr.bas -- see ../visitfields-expr.test
type S
    derive fields
    as long a
end type
type Pr
    as integer z
    declare sub Visit( byval nm as string, byref x as const long )
end type
sub Pr.Visit( byval nm as string, byref x as const long )
end sub
function Make( ) as S
    dim as S r
    return r
end function
dim as Pr p
visitfields( Make( ), p )
