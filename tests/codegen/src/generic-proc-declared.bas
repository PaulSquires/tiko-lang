'' A FORWARD-DECLARED GENERIC PROCEDURE, alone and beside an ordinary overload of its name.
'' Both were TKO0993 (the MIR verifier: "calls emit<10> with 1 arguments, which declares 0"):
'' the instantiation re-parsed the bodiless DECLARE. See generic-proc-declared-run.test.
''
'' Every body prints only its argument, so the output says the parameter arrived and NOT
'' which overload took the call -- generic against ordinary ranking is an open question
'' (RFC 0020 Q2), and this test is not the place that decides it.

declare sub Emit overload( byval x as longint )
declare sub Emit( of U )( byval x as U )

declare function Twice( of T )( byval x as T ) as T

sub Emit( byval x as longint )
    print x
end sub

sub Emit( of U )( byval x as U )
    print x
end sub

function Twice( of T )( byval x as T ) as T
    return x + x
end function

dim as longint i = 1
Emit( i )
Emit( 2.5 )
print Twice( 21 )
print Twice( 1.25 )
