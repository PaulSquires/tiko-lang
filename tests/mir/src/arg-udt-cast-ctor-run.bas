'' An ARGUMENT for a UDT parameter that reaches it only through a constructor taking what the
'' argument CASTS to: E's 'operator cast', then D's constructor, then the call, as fbc-modern
'' 1.20 builds it. tiko refused every one with TKO0698, and the overloaded 'ov( ev )' got past
'' Check and stopped in lowering (TKO0994). Byval and 'byref const' parameters; constructors
'' taking the cast's result byval and byref, plain and owning a string; a procedure, a method,
'' an overload, a call's result and an array element. fbc-modern 1.20 prints these lines.
type Other : as long v : end type
type Owner : as string s : declare destructor( ) : end type
destructor Owner( ) : s = "" : end destructor
type E
    as long n
    declare operator cast( ) as Other
    declare operator cast( ) as Owner
end type
operator E.cast( ) as Other
    dim as Other o : o.v = n * 7 : return o
end operator
operator E.cast( ) as Owner
    dim as Owner o : o.s = "e" & n : return o
end operator
type D : as long k : declare constructor( byval o as Other ) : end type
constructor D( byval o as Other ) : k = o.v + 1 : end constructor
type DR : as long k : declare constructor( byref o as Other ) : end type
constructor DR( byref o as Other ) : k = o.v + 2 : end constructor
type DS : as string k : declare constructor( byval o as Owner ) : declare destructor( ) : end type
constructor DS( byval o as Owner ) : k = "<" & o.s & ">" : end constructor
destructor DS( ) : end destructor
type DSR : as string k : declare constructor( byref o as Owner ) : end type
constructor DSR( byref o as Owner ) : k = "{" & o.s & "}" : end constructor
sub takeD( byval x as D ) : print x.k; : end sub
sub takeDc( byref x as const D ) : print x.k; : end sub
sub takeDR( byval x as DR ) : print x.k; : end sub
sub takeDRc( byref x as const DR ) : print x.k; : end sub
sub takeDS( byval x as DS ) : print " "; x.k; : end sub
sub takeDSc( byref x as const DS ) : print " "; x.k; : end sub
sub takeDSR( byval x as DSR ) : print " "; x.k; : end sub
sub takeDSRc( byref x as const DSR ) : print " "; x.k; : end sub
function fD( byval x as D, byval m as long ) as long : return x.k * m : end function
sub ov overload( byval x as D ) : print " ovD"; x.k; : end sub
sub ov( byval x as long ) : print " ovL"; x; : end sub
type Host
    as long pad
    declare sub m( byval x as D )
end type
sub Host.m( byval x as D ) : print " m"; x.k; : end sub
function mkE( byval n as long ) as E
    dim as E r : r.n = n : return r
end function

dim as E ev : ev.n = 2
takeD( ev ) : takeDc( ev ) : takeDR( ev ) : takeDRc( ev ) : print
takeDS( ev ) : takeDSc( ev ) : takeDSR( ev ) : takeDSRc( ev ) : print
print fD( ev, 3 );
ov( ev )
dim as Host h : h.m( ev ) : print
takeD( mkE( 5 ) ) : takeDc( mkE( 5 ) )
dim as E arr(1) : arr(1).n = 4 : takeD( arr(1) ) : print
