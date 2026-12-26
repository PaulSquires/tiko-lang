'' A TEXT STORED IN A RECORD: only one with a ustring in it is, and only over a 'string' first field.
type T : s as string : n as long : end type
dim t_ as T, u as ustring = "u", s as string = "s", w as wstring * 4 = "w"
t_ = s & "a"
t_ = w & "a"
t_ = u & "a"
