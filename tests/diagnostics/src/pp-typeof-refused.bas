type R : c as long : end type
dim r1 as R
#if typeof( r1.nope ) = typeof( long )
#endif
#if typeof( nope.c ) = typeof( long )
#endif
#if typeof( r1.c( ) ) = typeof( long )
#endif
#if typeof( ) = typeof( long )
#endif
#if typeof( r1.c, 1 ) = typeof( long )
#endif
#if defined( r1.c )
#endif
#if defined( nope.c )
#endif
