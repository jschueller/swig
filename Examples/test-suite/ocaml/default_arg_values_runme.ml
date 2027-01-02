open Swig
open Default_arg_values

let _ =
  let d = new_Display (Obj.magic C_void) in
  assert (get_float (( invoke ( d ) ) "draw1" (Obj.magic C_void) ) = 0.);
  let arg = C_float 12. in
  assert (get_float (( invoke ( d ) ) "draw1" (Obj.magic ( arg)) ) = 12.);
  let arg = C_float 123. in
  let p = _createPtr (Obj.magic ( arg)) in
  assert (get_float (( invoke ( d ) ) "draw2" (Obj.magic C_void) ) = 0.);
  assert (get_float (( invoke ( d ) ) "draw2" (Obj.magic ( p)) ) = 123.);
  assert (get_bool (( invoke ( d ) ) "bool0" (Obj.magic C_void) ) = false);
  assert (get_bool (( invoke ( d ) ) "bool1" (Obj.magic C_void) ) = true);
  assert (get_bool (( invoke ( d ) ) "mybool0" (Obj.magic C_void) ) = false);
  assert (get_bool (( invoke ( d ) ) "mybool1" (Obj.magic C_void) ) = true)
;;
