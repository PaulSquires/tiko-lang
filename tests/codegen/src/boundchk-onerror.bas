'' -exx, -O2: each failing subscript check reaches its procedure's ON LOCAL ERROR handler
'' with ERR set, through every shape of the inline check (mir/lowerboundchk.tiko) -- a
'' fixed array with lbound 0 (the one unsigned compare), a fixed array with another lbound
'' (the signed pair, both ends), a REDIM-ed array (bounds from the descriptor) and an
'' undimensioned one (the dimension check: error 18 is tiko's, T21; fbc 1.10.1 faults with
'' 12). In-range accesses beside them must not fire. Then an uncaught negative index at
'' module level aborts with fbc's message and exit 6.
''
'' fbc 1.10.1 prints 6 for each of the first four, measured. ERR is copied before PRINT:
'' the print resets it, and 'print "x"; err' shows 0 under fbc too.
'' LOCAL, because a plain ON ERROR outlives its procedure and the module-level error
'' would jump into the dead frame of the last one.

sub fixed0( byval i as integer )
    dim as integer e
    on local error goto oops
    dim as integer a( 0 to 2 )
    a( 2 ) = 7
    a( i ) = 1
    print "fixed0 missed"
    goto done
    oops:
    e = err
    print "fixed0 caught"; e
    done:
end sub

sub fixedlb( byval i as integer )
    dim as integer e
    on local error goto oops
    dim as integer a( 1 to 3 )
    a( 1 ) = 7
    a( i ) = 1
    print "fixedlb missed"
    goto done
    oops:
    e = err
    print "fixedlb caught"; e
    done:
end sub

sub dyn( byval i as integer )
    dim as integer e
    on local error goto oops
    dim as integer a( )
    redim a( 1 to 3 )
    a( 3 ) = 7
    a( i ) = 1
    print "dyn missed"
    goto done
    oops:
    e = err
    print "dyn caught"; e
    done:
end sub

sub undim( byval i as integer )
    dim as integer e
    on local error goto oops
    dim as integer a( )
    a( i ) = 1
    print "undim missed"
    goto done
    oops:
    e = err
    print "undim caught"; e
    done:
end sub

fixed0( 3 )
fixedlb( 0 )
fixedlb( 4 )
dyn( 9 )
undim( 0 )

dim as integer b( 0 to 2 )
dim as integer j = -1
b( j ) = 5
print "not reached"
