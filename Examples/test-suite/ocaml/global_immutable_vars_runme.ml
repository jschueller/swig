open Swig
open Global_immutable_vars

let read_only f = try ignore (f ()); false with Failure _ -> true

let () =
  assert (get_int (_default_mutable_var C_void ) = 40);
  assert (get_int (_global_immutable_var C_void ) = 41);
  assert (get_int (_specific_mutable_var C_void ) = 42);
  assert (get_int (_global_mutable_var C_void ) = 43);
  assert (get_int (_specific_immutable_var C_void ) = 44);

  ignore (_default_mutable_var (C_int 80));
  assert (get_int (_default_mutable_var C_void ) = 80);
  ignore (_specific_mutable_var (C_int 82));
  assert (get_int (_specific_mutable_var C_void ) = 82);
  ignore (_global_mutable_var (C_int 83));
  assert (get_int (_global_mutable_var C_void ) = 83);

  assert (read_only (fun () -> _global_immutable_var (C_int 81)));
  assert (read_only (fun () -> _specific_immutable_var (C_int 81)));

  assert (get_int (_check_values (C_list [ C_int 80; C_int 41; C_int 82; C_int 83; C_int 44 ]) ) <> 0)
