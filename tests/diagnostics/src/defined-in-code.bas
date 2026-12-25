dim x as long
print defined( x )
print defined( nosuch )
x = defined( x )
if defined( x ) then print 1
print 1 + defined( x )
#assert defined( x )
#assert not defined( nosuch )
#if defined( x )
print "yes"
#endif
