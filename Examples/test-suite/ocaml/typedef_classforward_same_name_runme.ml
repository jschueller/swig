open Swig
open Typedef_classforward_same_name

let _ =
  let foo = new_Foo (Obj.magic C_void) in
  ignore (( invoke ( foo ) ) "[x]" (Obj.magic ( C_int 5)));
  assert (get_int (_extractFoo (Obj.magic ( foo)) ) = 5);
  let boo = new_Boo (Obj.magic C_void) in
  ignore (( invoke ( boo ) ) "[x]" (Obj.magic ( C_int 5)));
  assert (get_int (_extractBoo (Obj.magic ( boo)) ) = 5)
;;
