'' A PLAIN SELECT CASE over an integer, as a switch where every value is a constant the subject
'' holds (src/mir/lowerswitch.tiko), else the chain. Each line ends in '|'.
function Pick( byval x as long ) as string
    select case x
    case 1 : return "one"
    case 2, 3 : return "two-three"
    case 3 : return "three-again"
    case 10 to 12 : return "ten-twelve"
    case 100 to 100000 : return "wide"
    case -5 : return "minus-five"
    case else : return "else"
    end select
end function
function PickU( byval u as ubyte ) as string
    select case u
    case 255 : return "max"
    case 300 : return "never"
    case -1 : return "never-neg"
    case 0 to 3 : return "low"
    case else : return "else"
    end select
end function
function PickIs( byval x as integer ) as string
    select case x
    case 7 : return "seven"
    case is > 100 : return "big"
    case else : return "else"
    end select
end function
dim as long xs(0 to 11) = { 1, 2, 3, 4, 10, 12, 13, 100, 5000, 100000, 100001, -5 }
for i as long = 0 to 11
    print "p"; i; ":"; Pick( xs(i) ); "|"
next
dim as ubyte us(0 to 4) = { 255, 44, 0, 3, 4 }
for i as long = 0 to 4
    print "u"; i; ":"; PickU( us(i) ); "|"
next
print "i:"; PickIs( 7 ); " "; PickIs( 101 ); " "; PickIs( 50 ); "|"
function Dup( byval x as short ) as string
    select case x
    case 2, 3 : return "a"
    case 3 : return "b"
    case 4 to 6, -1 : return "c"
    end select
    return "none"
end function
print "d:"; Dup( 2 ); Dup( 3 ); Dup( 5 ); Dup( -1 ); Dup( 7 ); "|"
dim as long n = 0
for j as long = 0 to 39
    select case j mod 4
    case 0 : n += j
    case 1 : n -= 1
    case 2, 3 : n xor= j
    end select
next
print "n:"; n; "|"
