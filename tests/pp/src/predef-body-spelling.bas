'' text of a predefined macro's body, quoted
#define q( x ) #x
#define p( x ) q( x )
dim i as long
print p( lobyte( i ) )
print p( hiword( i ) )
