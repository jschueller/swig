open Swig
open Member_immutable_vars

let read_only f = try ignore (f ()); false with Failure _ -> true

let () =
  let v = new_ImmutableVars (Obj.magic C_void) in
  ignore ((invoke v) "[mutable_var]" (C_int 80));
  assert (get_int ((invoke v) "[mutable_var]" C_void ) = 80);
  assert (read_only (fun () -> (invoke v) "[specific_immutable_var]" (C_int 81)));
  assert (get_int ((invoke v) "[specific_immutable_var]" C_void ) = 41);
  assert (read_only (fun () -> (invoke v) "[const_var]" (C_int 82)));
  assert (get_int ((invoke v) "[const_var]" C_void ) = 42);

  let d = new_DerivedImmutableVars (Obj.magic C_void) in
  ignore ((invoke d) "[derived_mutable_var]" (C_int 83));
  assert (get_int ((invoke d) "[derived_mutable_var]" C_void ) = 83);
  ignore ((invoke d) "[mutable_var]" (C_int 84));
  assert (get_int ((invoke d) "[mutable_var]" C_void ) = 84);
  assert (read_only (fun () -> (invoke d) "[specific_immutable_var]" (C_int 85)));
  assert (get_int ((invoke d) "[specific_immutable_var]" C_void ) = 41)
