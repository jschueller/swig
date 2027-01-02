open Swig
open Multichar_constant

let _ =
  (* Multicharacter constants have type int, not char. *)
  assert ((get_int (_MULTICHAR_AB (Obj.magic C_void) )) = (get_int (_imulti_ab (Obj.magic C_void) )));
;;
