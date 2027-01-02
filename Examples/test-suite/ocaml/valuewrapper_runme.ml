open Swig
open Valuewrapper

let _ =
  let x1 = new_Xi (Obj.magic ( C_int 5)) and y1 = new_YXi (Obj.magic C_void) in
  assert (get_int (( invoke ( y1 ) ) "spam" (Obj.magic ( x1)) ) = 0);
  assert (get_int (( invoke ( y1 ) ) "spam" (Obj.magic C_void) ) = 0)
;;
