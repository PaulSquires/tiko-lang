'' Calling an EMPTY delegate under -exx: runtime error 7 at the caller's line.
type IntFn as delegate function( byval x as long ) as long
dim as IntFn e
print "before"
print e( 1 )
print "after"
