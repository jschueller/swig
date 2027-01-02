open Swig
open Static_const_member

let _ =
  assert (get_int (_X_PN (Obj.magic C_void) ) = 0);
  assert (get_int (_X_CN (Obj.magic C_void) ) = 1);
  assert (get_int (_X_EN (Obj.magic C_void) ) = 2);
  assert (get_char (_X_CHARTEST (Obj.magic C_void) ) = 'A');
  assert (get_char (_CharTemplateB_CHARTEST (Obj.magic C_void) ) = 'B');
;;
