open Swig
open Arrays_null

let null_rejected f = try ignore (f ()); false with Invalid_argument _ -> true

let _ =
  let s = new_ArraysNull (Obj.magic C_void) in
  let other = new_ArraysNull (Obj.magic C_void) in
  ignore (_arrays_null_fill (C_list [ other; C_int 10 ]));
  ignore ((invoke s) "[ints]" ((invoke other) "[ints]" C_void));
  ignore ((invoke s) "[items]" ((invoke other) "[items]" C_void));
  ignore ((invoke s) "[grid]" ((invoke other) "[grid]" C_void));
  ignore ((invoke s) "[cube]" ((invoke other) "[cube]" C_void));
  assert (get_int (_arrays_null_check (C_list [ s; C_int 10 ]) ) = 1);

  (* Setting an array member or global variable to NULL is an error, as there is nothing to copy from *)
  assert (null_rejected (fun () -> (invoke s) "[ints]" (C_list [ C_void ])));
  assert (null_rejected (fun () -> (invoke s) "[items]" (C_list [ C_void ])));
  assert (null_rejected (fun () -> (invoke s) "[grid]" (C_list [ C_void ])));
  assert (null_rejected (fun () -> (invoke s) "[cube]" (C_list [ C_void ])));
  assert (get_int (_arrays_null_check (C_list [ s; C_int 10 ]) ) = 1);

  ignore (_arrays_null_ints ((invoke s) "[ints]" C_void));
  ignore (_arrays_null_items ((invoke s) "[items]" C_void));
  ignore (_arrays_null_grid ((invoke s) "[grid]" C_void));
  ignore (_arrays_null_cube ((invoke s) "[cube]" C_void));
  assert (get_int (_arrays_null_globals_check (C_int 10) ) = 1);

  (* C_void alone reads a global variable, so a NULL pointer is used to set one to NULL *)
  let null = C_ptr (0L, 0L) in
  assert (null_rejected (fun () -> _arrays_null_ints null));
  assert (null_rejected (fun () -> _arrays_null_items null));
  assert (null_rejected (fun () -> _arrays_null_grid null));
  assert (null_rejected (fun () -> _arrays_null_cube null));
  assert (null_rejected (fun () -> _arrays_null_ints_ref null));
  assert (null_rejected (fun () -> _arrays_null_bools null));
  assert (get_int (_arrays_null_globals_check (C_int 10) ) = 1);

  (* C_void is passed on as a NULL pointer for an array parameter *)
  assert (get_int (_arrays_null_ints_isnull (C_list [ C_void ]) ) = 1);
  assert (get_int (_arrays_null_ints_unsized_isnull (C_list [ C_void ]) ) = 1);
  assert (get_int (_arrays_null_enums_isnull (C_list [ C_void ]) ) = 1);
  assert (get_int (_arrays_null_enums_unsized_isnull (C_list [ C_void ]) ) = 1);
  assert (get_int (_arrays_null_items_isnull (C_list [ C_void ]) ) = 1);
  assert (get_int (_arrays_null_items_unsized_isnull (C_list [ C_void ]) ) = 1);
  assert (get_int (_arrays_null_bools_isnull (C_list [ C_void ]) ) = 1);
  assert (get_int (_arrays_null_bools_unsized_isnull (C_list [ C_void ]) ) = 1);
  assert (get_int (_arrays_null_chars_isnull (C_list [ C_void ]) ) = 1);
  assert (get_int (_arrays_null_chars_unsized_isnull (C_list [ C_void ]) ) = 1);
  assert (get_int (_arrays_null_strings_isnull (C_list [ C_void ]) ) = 1);
  assert (get_int (_arrays_null_strings_unsized_isnull (C_list [ C_void ]) ) = 1);

  (* A reference to an array cannot be NULL *)
  assert (null_rejected (fun () -> _arrays_null_ints_ref_first (C_list [ C_void ])))
;;
