type P
    z as zstring * 8
    declare operator cast( ) as zstring ptr
end type
operator P.cast( ) as zstring ptr : return @z : end operator
dim u as P
print dir( u )
run u
print using u; 1
dim h as any ptr = dylibload( u )
