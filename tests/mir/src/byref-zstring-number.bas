'' A CALL THAT ANSWERS 'byref as zstring' OR 'byref as wstring', WHERE A NUMBER IS WANTED, is its first
'' character. fbc 1.10.1 and 1.20 print the same. tiko stored part of the address.
dim shared z as zstring * 8 = "Abc", w as wstring * 8 = "Bcd"
z[ 0 ] = 200
function zr( ) byref as zstring : return z : end function
function zc( ) byref as const zstring : return z : end function
function wr( ) byref as wstring : return w : end function
type T
  n as long
  declare function m( ) byref as zstring
  declare property p( ) byref as zstring
end type
function T.m( ) byref as zstring : return z : end function
property T.p( ) byref as zstring : return z : end property
dim shared t_ as T
dim fp as function( ) byref as zstring = @zr
scope : dim v as byte : v = zr( ) : print v; : end scope
scope : dim v as ubyte : v = zr( ) : print v; : v = wr( ) : print v; : end scope
scope : dim v as short : v = zr( ) : print v; : end scope
scope : dim v as ushort : v = zr( ) : print v; : v = wr( ) : print v; : end scope
scope : dim v as long : v = zr( ) : print v; : v = wr( ) : print v; : v = zc( ) : print v; : end scope
scope : dim v as ulong : v = zr( ) : print v; : end scope
scope : dim v as integer : v = zr( ) : print v; : v = wr( ) : print v : end scope
scope : dim v as uinteger : v = zr( ) : print v; : end scope
scope : dim v as longint : v = zr( ) : print v; : end scope
scope : dim v as ulongint : v = zr( ) : print v; : end scope
scope : dim v as single : v = zr( ) : print v; : end scope
scope : dim v as double : v = zr( ) : print v; : v = wr( ) : print v; : end scope
scope : dim v as boolean : v = zr( ) : print v : end scope
dim l as long
l = zr : print l; : l = (zr( )) : print l; : l = t_.m( ) : print l; : l = t_.m : print l; : l = t_.p : print l; : l = fp( ) : print l
dim i1 as long = zr( ), i2 as double = wr( ), i3( 1 ) as long = { zr( ), 1 } : print i1; i2; i3( 0 )
dim shared g as long : g = zr( ) : print g; : t_.n = zr( ) : print t_.n; : i3( 1 ) = zr( ) : print i3( 1 )
l = 1 : l += zr( ) : print l; : l -= zr( ) : print l; : l *= wr( ) : print l
dim p as long ptr = new long( zr( ) ) : print *p; : *p = 0 : *p = zr( ) : print *p : delete p
function gz( ) as long : return zr( ) : end function
function hz( ) as double : function = zr( ) : end function
print gz( ); hz( )
for k as long = zr( ) to zr( ) : print "for"; k : next
select case 200 : case zr( ) : print "case" : case else : print "else" : end select
print cint( zr( ) ); zr( ) + 1; zr( ) = 200; -zr( ); abs( zr( ) ); left( "abcd", wr( ) - 64 )
'' Named with no brackets it is the same call, for a number and for a text.
dim tx as string = zr : print len( tx ); : tx = zr & "x" : print len( tx ); len( zr ); " "; mid( zr, 2 ); " "; str( wr )
type R : k as long : d as double : a( 1 ) as ubyte : end type
dim r_ as R = ( zr( ), zr, { 1, zr( ) } ), ra( 1 ) as R = { ( 1, 2 ), ( zr( ), 3 ) } : print r_.k; r_.d; r_.a( 1 ); ra( 1 ).k
poke @l, zr( ) : print l and 255; @zr = procptr( zr ); len( *@( zr( ) ) )
