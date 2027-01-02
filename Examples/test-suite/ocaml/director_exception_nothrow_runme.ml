open Swig
open Director_exception_nothrow

let _MyBar ob meth args =
  match meth with
    | "pang" -> C_string "_MyBar::pang()"
    | _ -> (invoke ob) meth args

let a = new_derived_object new_Bar (_MyBar) (Obj.magic C_void)
let _ =  assert (get_string (_MyBar a "pang" (Obj.magic C_void) ) = "_MyBar::pang()")
let b = new_Bar (Obj.magic C_void)
let _ =  assert (get_string (( invoke ( b ) ) "pang" (Obj.magic C_void) ) = "Bar::pang()")
