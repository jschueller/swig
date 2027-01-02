open Swig
open Director_frob

let foo = new_Bravo (Obj.magic C_void)
let _ = assert (get_string (( invoke ( foo ) ) "abs_method" (Obj.magic C_void) ) = "Bravo::abs_method()")
