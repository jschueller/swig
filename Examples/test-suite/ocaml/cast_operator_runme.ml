open Swig
open Cast_operator

let a = new_A (Obj.magic C_void)
let _ = assert ((get_string (( invoke ( a ) ) "tochar" (Obj.magic C_void) )) = "hi")
