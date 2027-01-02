open Swig
open Using_inherit

let _ =
  let b = new_Bar (Obj.magic C_void) in
  assert (get_int (( invoke ( b ) ) "test" (Obj.magic ( C_int 3)) ) = 3);
  assert (get_float (( invoke ( b ) ) "test" (Obj.magic ( C_double 3.5)) ) = 3.5);
  let b = new_Bar2 (Obj.magic C_void) in
  assert (get_int (( invoke ( b ) ) "test" (Obj.magic ( C_int 3)) ) = 6);
  assert (get_float (( invoke ( b ) ) "test" (Obj.magic ( C_double 3.5)) ) = 7.0);
  let b = new_Bar3 (Obj.magic C_void) in
  assert (get_int (( invoke ( b ) ) "test" (Obj.magic ( C_int 3)) ) = 6);
  assert (get_float (( invoke ( b ) ) "test" (Obj.magic ( C_double 3.5)) ) = 7.0);
  let b = new_Bar4 (Obj.magic C_void) in
  assert (get_int (( invoke ( b ) ) "test" (Obj.magic ( C_int 3)) ) = 6);
  assert (get_float (( invoke ( b ) ) "test" (Obj.magic ( C_double 3.5)) ) = 7.0);

  let f = new_Fred1 (Obj.magic C_void) in
  assert (get_int (( invoke ( f ) ) "test" (Obj.magic ( C_int 3)) ) = 3);
  assert (get_float (( invoke ( f ) ) "test" (Obj.magic ( C_double 3.5)) ) = 7.0);
  let f = new_Fred2 (Obj.magic C_void) in
  assert (get_int (( invoke ( f ) ) "test" (Obj.magic ( C_int 3)) ) = 3);
  assert (get_float (( invoke ( f ) ) "test" (Obj.magic ( C_double 3.5)) ) = 7.0)
;;
