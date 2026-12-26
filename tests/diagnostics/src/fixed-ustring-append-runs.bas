'' '&=' and '+=' into a 'ustring * N', and 'select case' over one. See the .test.
type T
    as ustring * 5 u, v( 2 )
end type
dim as ustring * 8 g = "g"
dim as wstring * 9 w = "wi"
dim as ustring u = "us"
g &= "ab" : print g; len( g )
g = "x" : g &= w : print g
g = "x" : g += u : print g
g = "x" : g &= g & "a" & g : print g
g = "x" : g &= 5 : print g
g = "1234567" : g &= "89" : print g; len( g )
dim as T o
o.u = "a" : o.u &= "b" : o.u &= "123456" : print o.u; len( o.u )
o.v( 1 ) = "b" : o.v( 1 ) += "cdefg" : print o.v( 1 ); "["; o.v( 2 ); "]"
g = "two"
for i as long = 1 to 2
    select case g
    case "one" : print 1
    case "two", "three" : print 2
    case else : print "else"
    end select
    g = "other"
next
