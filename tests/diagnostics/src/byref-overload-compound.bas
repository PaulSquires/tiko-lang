dim shared g as long
function o overload( byval a as long ) byref as long
    o += 1
    return g
end function
function o( byval a as string ) byref as long
    return g
end function
function d( byval a as long = 1 ) byref as long
    d += 1
    return g
end function
function z( ) byref as long
    static n as long
    n += 1
    if n = 1 then z += 5
    return g
end function
z( )
print g
