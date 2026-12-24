type T : v as long : a as long : declare constructor( ) : declare sub m( ) : end type
constructor T( ) : v = 3 : end constructor
sub T.m( )
  static as T s1 = this
  static as long s2 = a
  static as long s3 = this.a
  static as long s4( 1 ) = { a, 2 }
  static as T s5
  static as long s6 = 4
  print s5.v; s6
end sub
dim t1 as T : t1.m( )
