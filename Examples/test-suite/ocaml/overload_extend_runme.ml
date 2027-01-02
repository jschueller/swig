open Swig
open Overload_extend

let _ =
  let f = new_Foo (Obj.magic C_void) in
  assert (get_int (( invoke ( f ) ) "test" (Obj.magic C_void) ) = 0);
  assert (get_int (( invoke ( f ) ) "test" (Obj.magic ( C_int 3)) ) = 1);
  assert (get_int (( invoke ( f ) ) "test" (Obj.magic ( C_string "hello")) ) = 2);
  assert (get_float (( invoke ( f ) ) "test" (Obj.magic ( C_list [ C_double 3. ; C_double 2. ])) ) = 5.);
  assert (get_float (( invoke ( f ) ) "test" (Obj.magic ( C_double 3.)) ) = 1003.)
;;
