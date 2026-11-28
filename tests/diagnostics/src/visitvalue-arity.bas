'' visitvalue-arity.bas -- see ../visitvalue-arity.test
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
dim as S v1
dim as Pr p
visitvalue( v1, p )
