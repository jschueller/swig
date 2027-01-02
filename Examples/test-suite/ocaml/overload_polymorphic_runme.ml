open Swig
open Overload_polymorphic

let _ =
  let t = new_Derived (Obj.magic C_void) in
  assert (get_int (_test (t) ) = 0);
  assert (get_int (_test (Obj.magic ( C_int 1)) ) = 1);
  assert (get_int (_test2 (t) ) = 1)
;;
