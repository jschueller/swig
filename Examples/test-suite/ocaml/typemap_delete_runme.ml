open Swig
open Typemap_delete

let r = new_Rect (Obj.magic ( C_int 123))
let _ = assert (get_int (( invoke ( r ) ) "[val]" (Obj.magic C_void) ) = 123)
