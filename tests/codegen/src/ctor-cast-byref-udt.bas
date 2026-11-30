'' A constructor argument reaching a BYREF UDT parameter through the argument's own
'' 'operator cast' -- fbc runs the cast, then the constructor ([cast][ctor]).
type BB
    as long v
end type

type AA
    as long n
    declare operator cast( ) as BB
end type

operator AA.cast( ) as BB
    print "[cast]";
    dim as BB b
    b.v = this.n * 10
    return b
end operator

type CC
    as long got
    declare constructor( byref b as BB )
end type

constructor CC( byref b as BB )
    print "[ctor]";
    this.got = b.v
end constructor

dim as AA a
a.n = 4
dim as CC c = CC( a )
print
print c.got
dim as CC d = a
print
print d.got
