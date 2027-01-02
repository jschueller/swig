open Swig
open Enums

let _ =
  assert (get_int (_GlobalInstance (Obj.magic C_void) ) = 0);
  ignore (_GlobalInstance (C_int 30));
  assert (get_int (_GlobalInstance (Obj.magic C_void) ) = 30)
;;
