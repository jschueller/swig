open Swig
open Global_vars

let _ = _init (Obj.magic C_void)

let _ =
  assert (get_string (_b (Obj.magic C_void) ) = "string b");
  assert (get_string (_b (Obj.magic ( C_string "a string value")) ) = "a string value");
  assert (get_string (_b (Obj.magic C_void) ) = "a string value");
  assert (get_int (_x (Obj.magic C_void) ) = 1234);
  assert (get_int (_x (Obj.magic ( C_int 9876)) ) = 9876);
  assert (get_int (_x (Obj.magic C_void) ) = 9876);
  assert (get_int (_Hi (Obj.magic C_void) ) = 0);
  assert (get_int (_Hola (Obj.magic C_void) ) = 1);
;;
