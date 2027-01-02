open Swig
open Pointer_reference

let _ =
  let s = _get (Obj.magic C_void) in
  assert (get_int ((( invoke ( s ) ) "[value]" (Obj.magic C_void)) ) = 10);
  let ss = new_Struct (Obj.magic ( C_int 20)) in
  ignore (_set ss);
  let instance = create_Struct_from_ptr (_Struct_instance (Obj.magic C_void)) in
  assert (get_int ((( invoke ( instance ) ) "[value]" (Obj.magic C_void)) ) = 20);
  assert (get_int (_overloading (Obj.magic ( C_int 1)) ) = 111);
  assert (get_int (_overloading ss ) = 222);
  assert (get_int (_pointer_reference_typedef_const ss ) = 20);
  assert (get_int (_opaque_value (_opaque_pointer_reference (Obj.magic C_void)) ) = 30)
;;
