open Swig
open Abstract_access

let d = new_D (Obj.magic C_void)
let _ = assert ((get_int (( invoke ( d ) ) "do_x" (Obj.magic C_void) )) = 1)
