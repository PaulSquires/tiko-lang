'' -exx, -O2: the inline null check (mir/lowerboundchk.tiko, EmitNullCheck_) still reaches
'' an ON LOCAL ERROR handler with ERR 7 for each dereference shape it guards -- '*p' read,
'' '*p' written, 'p->field' and 'p[i]' -- and a valid pointer beside them must not fire.
'' Then an uncaught null dereference at module level aborts with exit 7. ERR is copied
'' before PRINT, which resets it (fbc prints 0 for 'print "x"; err' too). fbc 1.10.1
'' prints the same four 7s, measured.

type T
    as integer a, b
end type

sub readp( byval p as integer ptr )
    dim as integer e
    on local error goto h
    dim as integer v = *p
    print "readp missed"; v
    exit sub
h:
    e = err
    print "readp caught"; e
end sub

sub writep( byval p as integer ptr )
    dim as integer e
    on local error goto h
    *p = 1
    print "writep missed"
    exit sub
h:
    e = err
    print "writep caught"; e
end sub

sub arrow( byval p as T ptr )
    dim as integer e
    on local error goto h
    p->b = 2
    print "arrow missed"
    exit sub
h:
    e = err
    print "arrow caught"; e
end sub

sub index( byval p as integer ptr, byval i as integer )
    dim as integer e
    on local error goto h
    p[i] = 3
    print "index missed"
    exit sub
h:
    e = err
    print "index caught"; e
end sub

dim as integer ok = 5
readp( @ok )
readp( 0 )
writep( 0 )
arrow( 0 )
index( 0, 4 )

dim as integer ptr q = 0
print *q
print "not reached"
