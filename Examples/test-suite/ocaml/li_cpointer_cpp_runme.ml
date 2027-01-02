open Swig
open Li_cpointer_cpp

let _ =
  let p = _new_intp (Obj.magic C_void) in
  assert (get_int (_intp_value (Obj.magic ( p)) ) = 0);
  assert (_intp_assign (Obj.magic ( C_list [ p ; C_int 3 ])) = C_void);
  assert (get_int (_intp_value (Obj.magic ( p)) ) = 3);
  assert (_delete_intp (Obj.magic ( p)) = C_void)
;;
