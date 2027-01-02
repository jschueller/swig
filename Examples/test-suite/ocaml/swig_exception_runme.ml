open Swig
open Swig_exception

let _ =
  let c = new_Circle (Obj.magic ( C_int 10)) and s = new_Square (Obj.magic ( C_int 10)) in
  assert (get_int (_Shape_nshapes (Obj.magic C_void) ) = 2);
  try
    ignore (( invoke ( c ) ) "throwException" (Obj.magic C_void)); assert false
  with Sys_error msg -> assert (msg = "OK");
  let _ = ( invoke ( c ) ) "~" (Obj.magic C_void) in
  let _ = ( invoke ( s ) ) "~" (Obj.magic C_void) in
  assert (get_int (_Shape_nshapes (Obj.magic C_void) ) = 0);
;;
