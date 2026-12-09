'' ALIAS STRINGS AND ESCAPES (fbc issue #475). An escaped alias is decoded as any escaped
'' literal is -- the escape is decimal, so !"B\66" is BB -- and a plain one is the text as
'' written, backslash and all. Both went out as LLVM hex escapes: Bf, Cf, De.
extern MyVar2 alias !"B\66" as long
extern MyVar3 alias "C\66" as long
declare function fx alias !"D\65" () as long
print MyVar2 + MyVar3 + fx()
