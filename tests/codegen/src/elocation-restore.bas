'' -elocation keeps the procedure name as GLOBAL STATE, saved at entry and restored at every
'' exit, and tiko now does that with loads and stores through tko_ErrorNameSlots instead of
'' fbc's fb_ErrorSetFuncName calls (mir/lowerframe.tiko). Built -exx -O2, so the small
'' procedures here are inlined and LLVM drops what it can prove dead: what must survive is
'' every name a program can observe.
''
''   - erfn( ) in a handler names the procedure the error happened in (CATCHER);
''   - after CATCHER returns, an error in its caller names the CALLER (OUTER), which is the
''     restore -- without it the name would still be CATCHER;
''   - an uncaught bounds error in an inlined procedure aborts naming it (INNER).
''
'' fbc 1.10.1 prints the same three, measured.

sub inner( byval i as integer )
    dim as integer a( 0 to 2 )
    a( i ) = 1
end sub

sub catcher( )
    on local error goto h
    error 5
    exit sub
h:
    print "catcher sees "; *erfn( )
end sub

sub outer( )
    on local error goto h
    catcher( )
    error 9
    exit sub
h:
    print "outer sees "; *erfn( )
end sub

outer( )
inner( 1 )
inner( 5 )
print "not reached"
