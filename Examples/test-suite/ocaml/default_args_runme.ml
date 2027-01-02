open Swig
open Default_args

let _ =
  assert (get_int (_anonymous (Obj.magic C_void) ) = 7771);
  assert (get_int (_anonymous (Obj.magic ( C_int 1234)) ) = 1234);
  assert (get_bool (_booltest (Obj.magic C_void) ) = true);
  assert (get_bool (_booltest (Obj.magic ( C_bool true)) ) = true);
  assert (get_bool (_booltest (Obj.magic ( C_bool false)) ) = false);
  let ec = new_EnumClass (Obj.magic C_void) in
  assert (get_bool (( invoke ( ec ) ) "blah" (Obj.magic C_void) ) = true);
  let de = new_DerivedEnumClass (Obj.magic C_void) in
  assert (( invoke ( de ) ) "accelerate" (Obj.magic C_void) = C_void);
  let args = _SLOW (Obj.magic C_void) in
  assert (( invoke ( de ) ) "accelerate" (Obj.magic ( args)) = C_void);
  assert (get_int (_Statics_staticmethod (Obj.magic C_void) ) = 60);
  assert (_chops (C_enum `Cedar) = C_enum `Cedar);
  let tree = new_Tree (Obj.magic C_void) in
  let fir = C_enum `Fir in
  assert (( invoke ( tree ) ) "chops" (Obj.magic ( fir)) = C_void);
  assert (get_float (_cfunc1 (Obj.magic ( C_int 1)) ) = 2.);
  assert (get_float (_cfunc2 (Obj.magic ( C_int 1)) ) = 3.);
  assert (get_float (_cfunc3 (Obj.magic ( C_int 1)) ) = 4.);

  let f = new_Foo (Obj.magic C_void) in
  assert (( invoke ( f ) ) "newname" (Obj.magic C_void) = C_void);
  assert (( invoke ( f ) ) "newname" (Obj.magic ( C_int 1)) = C_void);
  (* TODO: There needs to be a more elegant way to pass NULL/nullptr. *)
  let args = C_list [ C_int 2 ; C_ptr (0L, 0L) ] in
  assert (get_int (( invoke ( f ) ) "double_if_void_ptr_is_null" (Obj.magic ( args)) ) = 4);
  assert (get_int (( invoke ( f ) ) "double_if_void_ptr_is_null" (Obj.magic ( C_int 3)) ) = 6);
  let args = C_list [ C_int 4 ; C_ptr (0L, 0L) ] in
  assert (get_int (( invoke ( f ) ) "double_if_handle_is_null" (Obj.magic ( args)) ) = 8);
  assert (get_int (( invoke ( f ) ) "double_if_handle_is_null" (Obj.magic ( C_int 5)) ) = 10);
  let args = C_list [ C_int 6 ; C_ptr (0L, 0L) ] in
  assert (get_int (( invoke ( f ) ) "double_if_dbl_ptr_is_null" (Obj.magic ( args)) ) = 12);
  assert (get_int (( invoke ( f ) ) "double_if_dbl_ptr_is_null" (Obj.magic ( C_int 7)) ) = 14);

  let k = new_Klass (Obj.magic ( C_int 22)) in
  let k2 = _Klass_inc (C_list [ C_int 100 ; k ]) in
  assert (get_int (( invoke ( k2 ) ) "[val]" (Obj.magic C_void) ) = 122);
  let k2 = _Klass_inc (Obj.magic ( C_int 100)) in
  assert (get_int (( invoke ( k2 ) ) "[val]" (Obj.magic C_void) ) = 99);
  let k2 = _Klass_inc (Obj.magic C_void) in
  assert (get_int (( invoke ( k2 ) ) "[val]" (Obj.magic C_void) ) = 0);

  assert (_seek (Obj.magic C_void) = C_void);
  assert (_seek (C_int64 10L) = C_void);

  assert (get_int (_slightly_off_square (Obj.magic ( C_int 10)) ) = 102);
  assert (get_int (_slightly_off_square (Obj.magic C_void) ) = 291);

  assert (get_char (_casts1 (Obj.magic C_void) ) = '\x00');
  assert (get_string (_casts2 (Obj.magic C_void) ) = "Hello");
  assert (get_string (_casts1 (Obj.magic ( C_string "Ciao")) ) = "Ciao");
  assert (get_char (_chartest1 (Obj.magic C_void) ) = 'x');
  assert (get_char (_chartest2 (Obj.magic C_void) ) = '\x00');
  assert (get_char (_chartest3 (Obj.magic C_void) ) = '\x01');
  assert (get_char (_chartest4 (Obj.magic C_void) ) = '\n');
  assert (get_char (_chartest5 (Obj.magic C_void) ) = 'B');
  assert (get_char (_chartest6 (Obj.magic C_void) ) = 'C');
;;
