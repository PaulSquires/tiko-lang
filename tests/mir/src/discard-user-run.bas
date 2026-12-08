'' 'discard' is a contextual word (claude-docs tiko-comparison/ERRORS-0.2.0.md part B): a program's own
'' 'sub discard' keeps its meaning, so 'discard F( )' calls it.
sub discard( byval x as integer )
 print "mine"; x
end sub
function F( ) as integer
 return 5
end function
discard F( )
