open Swig
open Template_extend1

let _ =
  let a = new_lBaz (Obj.magic C_void) and b = new_dBaz (Obj.magic C_void) in
  assert (get_string (( invoke ( a ) ) "foo" (Obj.magic C_void) ) = "lBaz::foo");
  assert (get_string (( invoke ( b ) ) "foo" (Obj.magic C_void) ) = "dBaz::foo")
;;
