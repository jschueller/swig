open Swig
open Multivalue

let _ =
  assert (_divide_l (Obj.magic ( C_list [ C_int 37 ; C_int 5 ])) = C_list [C_int 7;C_int 2]);
  assert (_divide_v (Obj.magic ( C_list [ C_int 41 ; C_int 7 ])) = C_list [C_int 5;C_int 6]);
  assert (_divide_mv (Obj.magic ( C_list [ C_int 91 ; C_int 13 ])) = C_list [C_int 7;C_int 0]);
;;
