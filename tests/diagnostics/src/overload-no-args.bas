type T
    a as long
    declare sub m( byval x as string )
    declare sub m( byval x as long )
end type
sub T.m( byval x as string ) : end sub
sub T.m( byval x as long ) : end sub
function ov overload( byval a as long ) as long : return 1 : end function
function ov( byval a as string ) as long : return 1 : end function
dim v as T
ov( )
v.m( )
print ov( )
