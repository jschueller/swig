open Swig
open Allowexcept

let _ =
  assert (_global_variable (Obj.magic C_void) = C_void);
  assert (_Foo_static_member_variable (Obj.magic C_void) = C_void)
;;
