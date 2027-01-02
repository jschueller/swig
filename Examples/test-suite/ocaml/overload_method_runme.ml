open Swig
open Overload_method

let _ =
  let b = new_Base (Obj.magic C_void) in
  assert (get_int (( invoke ( b ) ) "method" (Obj.magic C_void) ) = 42);
  assert (get_int (( invoke ( b ) ) "overloaded_method" (Obj.magic C_void) ) = 42);
  assert (( invoke ( b ) ) "overloaded_method" (Obj.magic ( C_int 5)) = C_void);
  assert (get_int (( invoke ( b ) ) "overloaded_method" (Obj.magic C_void) ) = 5);
  assert (get_int (( invoke ( b ) ) "method" (Obj.magic C_void) ) = 5);
;;
