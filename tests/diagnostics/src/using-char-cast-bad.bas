'' A record casting only to characters, under a number's field: fbc prints rubbish.
type Z : t as zstring * 8 : declare operator cast( ) byref as zstring : end type
operator Z.cast( ) byref as zstring : return t : end operator
dim a as Z : a.t = "abc"
print using "#"; a
print using "& ##.#"; a; a
const F = "\ \ ###" : print using F; 5; a
print using "_# &"; a
