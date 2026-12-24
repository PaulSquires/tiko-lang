type U : v as long : end type
type T
  a as long : b as long : u1 as U : ar( 2 ) as long : s as string
  declare const sub m( ) : declare const function f( ) byref as long
end type
sub T.m( )
  dim byref as long r1 = a
  dim byref as long r2 = this.a
  dim byref as long r3 = u1.v
  dim byref as long r4 = ar( 1 )
  dim byref as string r5 = s
  dim as long ptr p1 = @a
  p1 = @u1
  p1 = varptr( b )
  var byref r6 = a
  r6 = 5
  dim byref as const long c1 = a
  dim as const long ptr p2 = @a
  print c1; *p2; r6
end sub
function T.f( ) byref as long
  return a
end function
dim as const T k = T( )
dim byref as long r7 = k.a
dim as long ptr p3 = @k.a
dim byref as const long r8 = k.a
print r8
