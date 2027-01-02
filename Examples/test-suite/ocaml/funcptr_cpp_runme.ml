open Swig
open Funcptr_cpp

let _ =
  let fp = _ADD_BY_VALUE (Obj.magic C_void) in
  assert (get_int (_call1 (Obj.magic ( C_list [ fp ; C_int 10 ; C_int 11 ])) ) = 21);
  let fp = _ADD_BY_POINTER (Obj.magic C_void) in
  assert (get_int (_call2 (Obj.magic ( C_list [ fp ; C_int 12 ; C_int 13 ])) ) = 25);
  let fp = _ADD_BY_REFERENCE (Obj.magic C_void) in
  assert (get_int (_call3 (Obj.magic ( C_list [ fp ; C_int 14 ; C_int 15 ])) ) = 29);
  let fp = _ADD_BY_VALUE_C (Obj.magic C_void) in
  assert (get_int (_call1 (Obj.magic ( C_list [ fp ; C_int 2 ; C_int 3 ])) ) = 5);
;;
