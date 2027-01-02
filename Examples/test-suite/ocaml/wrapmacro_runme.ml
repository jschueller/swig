open Swig
open Wrapmacro

let _ =
  let args = C_list [ C_int64 2L ; C_int64 1L ] in
  assert (get_int (_maximum (Obj.magic ( args)) ) = 2);
  let args =  C_list [ C_double (2. /. 7.) ; C_double 256. ] in
  assert (get_float (_maximum (Obj.magic ( args)) ) = 256.);
  assert (get_int (_GUINT16_SWAP_LE_BE_CONSTANT (Obj.magic ( C_int 0x1234)) ) = 0x3412);
;;
