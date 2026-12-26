'' '@r = p' makes the reference r refer to *p. See the .test.
type Own
    as long v
    declare destructor( )
end type
destructor Own( ) : print "~"; v : end destructor
type Holder
    as long x
    static byref cur as long
    declare sub follow( byref o as Holder )
end type
dim shared as long g1 = 1, g2 = 2
dim shared byref sg as long = g1
dim shared byref sg2 as long = sg
dim byref Holder.cur as long = g1
namespace N
    dim shared byref nr as long = g2
end namespace
sub Holder.follow( byref o as Holder )
    @this = @o
    x = 9
    this.x += 1
end sub
sub param( byref a as long, byref b as long )
    @a = @b
    a = 50
end sub
sub text( byref s as string, byref t as string )
    @s = @t
    s &= "!"
end sub
sub counted( )
    static byref r as long = g1
    print r;
    @r = @g2
end sub
function pick( byref a as long, byref b as long, byval second as long ) byref as long
    dim byref r as long = a
    if second then @r = @b
    return r
end function
sub setp( byref p as long ptr, byval q as long ptr ) : p = q : end sub

dim as long a = 1, b = 2, arr( 3 ) = { 10, 11, 12, 13 }
dim byref r as long = a
@r = @b : print r;
r = 5 : print a; b
@r = @arr( 0 ) : @r += 2 : print r;
@r -= 1 : print r;
varptr( r ) = @a : print r;
( @r ) = @b : print r;
setp( @r, @arr( 3 ) ) : print r
dim as long ptr p = @a
dim byref r2 as long = b
@r = @a : swap @r, @r2 : print r; r2;
swap @r, p : print r; *p
@sg = @g2 : print sg; sg2; g1
@Holder.cur = @g2 : @N.nr = @g1 : print Holder.cur; N.nr
counted( ) : counted( ) : print
param( a, b ) : print a; b
pick( a, b, 1 ) = 60 : pick( a, b, 0 ) = 61 : print a; b
dim as string s = "s", t = "t"
text( s, t ) : print s; " "; t
dim byref rs as string = s
@rs = @t : rs = "new" : print s; " "; t
dim as Holder h1, h2
h1.follow( h2 ) : print h1.x; h2.x
scope
    dim as Own o1, o2
    o1.v = 1 : o2.v = 2
    dim byref ro as Own = o1
    @ro = @o2 : ro.v = 3
    print o1.v; o2.v
end scope
dim as long sum
for i as long = 0 to 3
    @r = @arr( i ) : sum += r
next
print sum
for each byref e as long in arr
    if e = 10 then @e = @a
    e = 7
next
print a; arr( 0 ); arr( 1 )
@r = 0 : print @r = 0
