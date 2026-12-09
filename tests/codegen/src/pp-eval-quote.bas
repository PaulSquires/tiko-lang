'' fbc #525: __FB_EVAL__ of a string holding a quote re-emits it DOUBLED, so it relexes as one
'' literal (fbc 1.10 wrote it raw: error 3 and warning 12). UNQUOTE still undoubles it.
#define tmp __FB_EVAL__( "hel" + "lo" )
#macro assign( sym, expr )
    __FB_UNQUOTE__( __FB_EVAL__( "#define " + sym + " " + __FB_QUOTE__( tmp ) ) )
#endmacro
assign( "x", 0 )
print __FB_EVAL__( "a""b" )
print __FB_QUOTE__( __FB_EVAL__( "a""b" ) )
print __FB_QUOTE__( __FB_EVAL__( "ab" ) )
print x
print "--"
