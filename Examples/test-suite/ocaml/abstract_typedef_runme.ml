open Swig
open Abstract_typedef

let e = new_Engine (Obj.magic C_void)
let a = new_A (Obj.magic C_void)
let _ =  assert ((get_bool (( invoke ( a ) ) "write" (Obj.magic ( e)) )) = true)
