open Swig
open Member_pointer

let _ =
  let area_pt = _areapt (Obj.magic C_void) in
  let perim_pt = _perimeterpt (Obj.magic C_void) in
  let s = new_Square (Obj.magic ( C_double 10.)) in
  assert (get_float (_do_op (Obj.magic ( C_list [ s ; area_pt ])) ) = 100.);
  assert (get_float (_do_op (Obj.magic ( C_list [ s ; perim_pt ])) ) = 40.);
  let area_var = _areavar (Obj.magic C_void) in
  let perim_var = _perimetervar (Obj.magic C_void) in
  assert (get_float (_do_op (Obj.magic ( C_list [ s ; area_var ])) ) = 100.);
  assert (get_float (_do_op (Obj.magic ( C_list [ s ; perim_var ])) ) = 40.);
  ignore (_areavar perim_pt);
  let area_var = _areavar (Obj.magic C_void) in
  assert (get_float (_do_op (Obj.magic ( C_list [ s ; area_var ])) ) = 40.);
  let area_const = _AREAPT (Obj.magic C_void) in
  let perim_const = _PERIMPT (Obj.magic C_void) in
  assert (get_float (_do_op (Obj.magic ( C_list [ s ; area_const ])) ) = 100.);
  assert (get_float (_do_op (Obj.magic ( C_list [ s ; perim_const ])) ) = 40.);
  assert (get_float (_do_op_td (Obj.magic ( C_list [ s ; perim_pt ])) ) = 40.);
  let perim_td = _perimeterpt_td (Obj.magic C_void) in
  assert (get_float (_do_op_td (Obj.magic ( C_list [ s ; perim_td ])) ) = 40.);
  assert (get_float (_do_op_cref (Obj.magic ( C_list [ s ; area_pt ])) ) = 100.);
  let perim_cref = _perimetervar_td_cref (Obj.magic C_void) in
  assert (get_float (_do_op_cref (Obj.magic ( C_list [ s ; perim_cref ])) ) = 40.);
  assert (get_float (_do_op (Obj.magic ( C_list [ s ; perim_cref ])) ) = 40.);
  let add_by_value = _ADD_BY_VALUE (Obj.magic C_void) in
  let add_by_pointer = _ADD_BY_POINTER (Obj.magic C_void) in
  let add_by_reference = _ADD_BY_REFERENCE (Obj.magic C_void) in
  assert (get_int (_call1 (Obj.magic ( C_list [ add_by_value ; C_int 1 ; C_int 2 ])) ) = 3);
  assert (get_int (_call2 (Obj.magic ( C_list [ add_by_pointer ; C_int 3 ; C_int 4 ])) ) = 7);
  assert (get_int (_call3 (Obj.magic ( C_list [ add_by_reference ; C_int 5 ; C_int 6 ])) ) = 11);
  assert (get_int (_call_overloaded (Obj.magic ( C_list [ add_by_value ; C_int 1 ; C_int 2 ])) ) = 3);
  assert (get_int (_call_overloaded (Obj.magic ( C_list [ add_by_pointer ; C_int 3 ; C_int 4 ])) ) = -7);
  assert (get_int (_call_overloaded (Obj.magic ( C_list [ C_int 10 ; C_int 5 ; C_int 6 ])) ) = 110);
  (try
    ignore (_do_op (Obj.magic ( C_list [ s ; add_by_value ]))); assert false
  with Failure _ -> ());
  (* A member pointer value is not a pointer to an object *)
  (try
    ignore (_do_op (Obj.magic ( C_list [ area_pt ; area_pt ]))); assert false
  with Failure _ -> ());
  try
    ignore (_do_op_cref (Obj.magic ( C_list [ s ; add_by_value ]))); assert false
  with Failure _ -> ()
;;
