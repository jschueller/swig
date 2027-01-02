open Swig
open Reference_global_vars

let _ =
  let tc = _getconstTC (Obj.magic C_void) in
  assert (get_int (( invoke ( tc ) ) "[num]" (Obj.magic C_void) ) = 33);

  let _ = _var_bool (_createref_bool (C_bool false)) in
  assert (get_bool (_value_bool (_var_bool (Obj.magic C_void)) ) = false);

  let _ = _var_bool (_createref_bool (C_bool true)) in
  assert (get_bool (_value_bool (_var_bool (Obj.magic C_void)) ) = true);

  let _ = _var_char (_createref_char (C_char 'w')) in
  assert (get_char (_value_char (_var_char (Obj.magic C_void)) ) = 'w');

  let _ = _var_unsigned_char (_createref_unsigned_char (C_uchar 'w')) in
  assert (get_char (_value_unsigned_char (_var_unsigned_char (Obj.magic C_void)) ) = 'w');

  let _ = _var_signed_char (_createref_signed_char (C_uchar 'w')) in
  assert (get_char (_value_signed_char (_var_signed_char (Obj.magic C_void)) ) = 'w');

  let _ = _var_short (_createref_short (C_short 10)) in
  assert (get_int (_value_short (_var_short (Obj.magic C_void)) ) = 10);

  let _ = _var_unsigned_short (_createref_unsigned_short (C_ushort 10)) in
  assert (get_int (_value_unsigned_short (_var_unsigned_short (Obj.magic C_void)) ) = 10);

  let _ = _var_int (_createref_int (C_int 10)) in
  assert (get_int (_value_int (_var_int (Obj.magic C_void)) ) = 10);

  let _ = _var_unsigned_int (_createref_unsigned_int (C_int 10)) in
  assert (get_int (_value_unsigned_int (_var_unsigned_int (Obj.magic C_void)) ) = 10);

  let _ = _var_long (_createref_long (C_int64 10L)) in
  assert (get_int (_value_long (_var_long (Obj.magic C_void)) ) = 10);

  let _ = _var_unsigned_long (_createref_unsigned_long (C_int64 10L)) in
  assert (get_int (_value_unsigned_long (_var_unsigned_long (Obj.magic C_void)) ) = 10);

  let _ = _var_long_long (_createref_long_long (C_int64 0x6FFFFFFFFFFFFFF8L)) in
  assert (_value_long_long (_var_long_long (Obj.magic C_void)) = C_int64 0x6FFFFFFFFFFFFFF8L);

  let _ = _var_unsigned_long_long (_createref_unsigned_long_long (C_int64 0x6FFFFFFFFFFFFFF8L)) in
  assert (_value_unsigned_long_long (_var_unsigned_long_long (Obj.magic C_void)) = C_int64 0x6FFFFFFFFFFFFFF8L);

  let _ = _var_float (_createref_float (C_float 10.)) in
  assert (get_float (_value_float (_var_float (Obj.magic C_void)) ) = 10.);

  let _ = _var_double (_createref_double (C_double 10.)) in
  assert (get_float (_value_double (_var_double (Obj.magic C_void)) ) = 10.);

  let tc = new_TestClass (Obj.magic ( C_int 20)) in
  let _ = _var_TestClass (_createref_TestClass (tc)) in
  let tc = _value_TestClass (_var_TestClass (Obj.magic C_void)) in
  assert (get_int (( invoke ( tc ) ) "[num]" (Obj.magic C_void) ) = 20);
;;
