type R : c as long : end type
dim r1 as R, l as long
#ifdef r1.c
#endif
#ifndef l.nope
#endif
#ifdef nope.x
#endif
#ifdef .l
#endif
#ifdef long.x
#endif
#if 0
#ifdef nope.x
#endif
#endif
#ifdef R.c
print "ok"
#endif
