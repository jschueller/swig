open Swig
open Template_tbase_template

let a = _make_Class_dd (Obj.magic C_void)
let _ = assert (get_string (( invoke ( a ) ) "test" (Obj.magic C_void) ) = "test")
