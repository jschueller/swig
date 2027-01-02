open Swig
open Using_extend

let _ =
  let f = new_FooBar (Obj.magic C_void) in
  assert (get_int (( invoke ( f ) ) "blah" (Obj.magic ( C_int 3)) ) = 3);
  assert (get_float (( invoke ( f ) ) "blah" (Obj.magic ( C_double 3.5)) ) = 3.5);
  assert (get_string (( invoke ( f ) ) "blah" (Obj.magic ( C_string "hello")) ) = "hello");
  assert (get_int (( invoke ( f ) ) "blah" (Obj.magic ( C_list [ C_int 3 ; C_int 4 ])) ) = 7);
  assert (get_float (( invoke ( f ) ) "blah" (Obj.magic ( C_list [ C_double 3.5 ; C_double 7.5 ])) ) = 11.);
  assert (get_int (( invoke ( f ) ) "duh" (Obj.magic ( C_int 3)) ) = 3)
;;
