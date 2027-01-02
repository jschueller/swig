open Swig
open Rename_rstrip_encoder

let s = new_SomeThing (Obj.magic C_void)
let _ =
  let a = new_AnotherThing (Obj.magic C_void) in
  assert (( invoke ( a ) ) "DoClsX" (Obj.magic C_void) = C_void)
;;
