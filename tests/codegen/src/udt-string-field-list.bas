'' A FIELD LIST OVER A TYPE HOLDING A VAR-LEN STRING -- a tiko extension (discussion #9):
'' fbc refuses every line marked * below with its error 24. Shared and namespace ones are
'' built in the module initialiser, static ones under their run-once guard, locals where
'' they are declared; destroyed in reverse at exit.
type Thing
    s as string
end type
type UThing
    u as ustring
end type
type Verb
    nm as string
    n as integer
    abbr as string
end type
type Outer
    t as Thing
    k as integer
end type
type Noisy
    s as string
    declare destructor( )
end type
destructor Noisy( )
    print "dtor "; s
end destructor
const K = "konst"
dim shared as Thing a1( 0 to 1 ) = { ( "x" ), ( "y" ) }                                  '' *
dim shared as UThing a2( 0 to 1 ) = { ( "ux" ), ( "uy" ) }                              '' *
dim shared as Verb verbs( 0 to 2 ) = { ( "print", 1, "?" ), ( "input", 2, "" ), ( "cls", 3, "c" ) }   '' *
dim shared as Thing s4 = ( K )                                                          '' *
dim shared as Thing a5( 0 to 1, 0 to 1 ) = { { ( "a" ), ( "b" ) }, { ( "c" ), ( "d" ) } } '' *
dim shared as Outer s6 = ( ( "in" & "ner" ), 3 )                                        '' *
dim shared as Noisy nz( 0 to 1 ) = { ( "n0" ), ( "n1" ) }                               '' *
namespace Ns
    dim as Thing nt( 0 to 1 ) = { ( "ns0" ), ( "ns1" ) }                                '' *
end namespace
dim as Thing m8( 0 to 1 ) = { ( "p" ), ( "q" ) }                                        '' *
dim as Thing s8 = ( "s8" )                                                              '' *
sub Proc( )
    dim as Thing la( 0 to 1 ) = { ( "la0" ), ( "la1" ) }                                '' *
    dim as Thing ls = ( "ls" )                                                          '' *
    static as Thing sa( 0 to 1 ) = { ( "sa0" ), ( "sa1" ) }                             '' *
    static as Thing ss = ( "ss" )                                                       '' *
    print la( 0 ).s; la( 1 ).s; ls.s; sa( 1 ).s; ss.s
    ss.s &= "+"
end sub
print a1( 0 ).s; a1( 1 ).s
print a2( 0 ).u; a2( 1 ).u
for i as integer = 0 to 2
    print verbs( i ).nm; verbs( i ).n; "["; verbs( i ).abbr; "]"
next
print s4.s
print a5( 0, 0 ).s; a5( 0, 1 ).s; a5( 1, 0 ).s; a5( 1, 1 ).s
print s6.t.s; s6.k
print Ns.nt( 0 ).s; Ns.nt( 1 ).s
print m8( 1 ).s; s8.s
a1( 1 ).s = "changed" : print a1( 1 ).s
Proc( )
Proc( )
print nz( 0 ).s; nz( 1 ).s
