open Swig
open Cpp_enum

let _ =
  let f = new_Foo (Obj.magic C_void) in
  assert (get_int ((( invoke ( f ) ) "[hola]" (Obj.magic C_void)) ) = 1);
  ignore (( invoke ( f ) ) "[hola]" (Obj.magic ( C_int 0)));
  assert (get_int ((( invoke ( f ) ) "[hola]" (Obj.magic C_void)) ) = 0);
  ignore (_hi (C_int 1));
  assert (get_int (_hi (Obj.magic C_void) ) = 1);
  ignore (_hi (C_int 0));
  assert (get_int (_hi (Obj.magic C_void) ) = 0)
;;
