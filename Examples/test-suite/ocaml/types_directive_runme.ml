open Swig
open Types_directive

let _ =
  (* Check that a Time1 instance is accepted where a Date instance is expected. *)
  let d1 = new_Time1 (Obj.magic ( C_list [ C_int 2001 ; C_int 2 ; C_int 3 ; C_int 60 ])) in
  let newDate = _add (Obj.magic ( C_list [ d1 ; C_int 7 ])) in
  assert (get_int (( invoke ( newDate ) ) "[day]" (Obj.magic C_void) ) = 10);

  (* Check that a Time2 instance is accepted where a Date instance is expected. *)
  let d2 = new_Time2 (Obj.magic ( C_list [ C_int 1999 ; C_int 8 ; C_int 7 ; C_int 60 ])) in
  let newDate = _add (Obj.magic ( C_list [ d2 ; C_int 7 ])) in
  assert (get_int (( invoke ( newDate ) ) "[day]" (Obj.magic C_void) ) = 14)
;;
