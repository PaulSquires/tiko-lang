'' '#if' compares an integer with a single as singles, and a named single is rounded.
#if 16777217 = 16777216.0f
print "a"
#endif
#if 16777216.0f = 16777217
print "b"
#endif
#if 16777217 > 16777216.0f
print "c"
#endif
#if 16777217 = 16777216.0
print "d"
#endif
#if 0.1f = 0.1
print "e"
#endif
const S as single = 16777216
const F = 16777216.0f
#if 16777217 = S
print "f"
#endif
#if F = 16777217
print "g"
#endif
#if 16777217 - 16777216.0f
print "h"
#endif
#if (16777216.0f + 1) = 16777216
print "i"
#endif
#if (0.1f + 0.2f) = (0.1 + 0.2)
print "j"
#endif
#if 16777217 <= 16777216.0f
print "k"
#endif
#if 16777217 <> 16777216!
print "l"
#endif
#if not (16777217 = 16777216.0f)
print "m"
#endif
#if 16777217ull = 16777216.0f
print "n"
#endif
#if 16777217 = (16777216.0f)
print "o"
#endif
#if 16777217 = -(-16777216.0f)
print "p"
#endif
#if 16777217 = csng( 16777216 )
print "q"
#endif
#if 16777217 = 16777216e0f
print "r"
#endif
#if 16777217.0 = 16777216.0f
print "s"
#endif
print "."
