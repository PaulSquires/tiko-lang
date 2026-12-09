'' typeof( this ) is the UDT, not the pointer the ABI passes -- typeof-this-run.test. fbc 1.10.1: 16 16 16.
type W
  x as integer
  y as integer
  declare sub mm()
end type
sub W.mm()
  dim q as typeof(this)
  print sizeof(q); sizeof(typeof(this)); sizeof(this)
end sub
dim ww as W
ww.mm()
