'' A BUILT-IN'S NAME ASSIGNED IN A METHOD OF A TYPE WITH NO SUCH FIELD: undeclared, as the
'' name is nothing here. It was TKO0408 for 'len' and an internal error (TKO0994) for 'width'.
'' fbc refuses both too: 6, "Expected '('", and 9, "Expected expression" (fbc-modern 1.20).
type Q
    k as integer
    declare sub M( )
end type
sub Q.M( )
    len = 7
    width = 3
end sub
