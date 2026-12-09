'' '#print typeof' / '#error typeof' that fbc 1.10.1 refuses -- print-typeof-errors.test.
dim j as long
#print typeof(nope)
#print typeof(k)
dim k as long
#print typeof(j
#print typeof()
#error typeof(j)
print 1
