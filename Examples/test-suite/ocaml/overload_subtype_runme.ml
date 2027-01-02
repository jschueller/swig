open Swig
open Overload_subtype

let _ =
  let f = new_Foo (Obj.magic C_void) and b = new_Bar (Obj.magic C_void) in
  assert (get_int (_spam (f) ) = 1);
  assert (get_int (_spam (b) ) = 2)
;;
