open Swig
open Primitive_ref

let _ =
  assert (get_int (_ref_int (Obj.magic ( C_int 3)) ) = 3);
  assert (get_int (_ref_short (Obj.magic ( C_int 3)) ) = 3);
  assert (get_int (_ref_ushort (Obj.magic ( C_int 3)) ) = 3);
  assert (get_int (_ref_long (Obj.magic ( C_int 3)) ) = 3);
  assert (get_int (_ref_ulong (Obj.magic ( C_int 3)) ) = 3);
  assert (get_int (_ref_schar (Obj.magic ( C_int 3)) ) = 3);
  assert (get_int (_ref_uchar (Obj.magic ( C_int 3)) ) = 3);
  assert (get_float (_ref_float (Obj.magic ( C_double 3.5)) ) = 3.5);
  assert (get_float (_ref_double (Obj.magic ( C_double 3.5)) ) = 3.5);
  assert (get_bool (_ref_bool (Obj.magic ( C_bool true)) ) = true);
  let arg = C_char 'x' in
  assert (get_char (_ref_char (Obj.magic ( arg)) ) = 'x');
  assert (get_int (_ref_over (Obj.magic ( C_int 0)) ) = 0);
  let a = new_A (Obj.magic ( C_int 12)) in
  assert (get_int (_ref_over (Obj.magic ( a)) ) = 12);
;;
