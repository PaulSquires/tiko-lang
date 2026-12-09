'' 'var' and 'const' start after their initialiser (fbc issue #521): over an outer name
'' of the same spelling, the initialiser reads the OUTER one. 'var i = i' bound itself.
'' '@p' in p's own DIM is not a read (TKO1152 stays quiet).
dim i as integer = 5
scope
    var i = i
    print i
    var i2 = i * 2
    print i2
end scope
scope
    var i = i + 1
    print i
end scope
const A = 3, B = A + 1
print B
dim p as any ptr = @p
print p = @p
