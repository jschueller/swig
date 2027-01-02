open Swig
open Exception_classname

let a = new_Exception (Obj.magic C_void)
let _ = assert (get_int (( invoke ( a ) ) "testfunc" (Obj.magic C_void) ) = 42)
