open Swig
open Template_rename

let _ =
  let i = new_iFoo (Obj.magic C_void) and d = new_dFoo (Obj.magic C_void) in
  assert (get_int (( invoke ( i ) ) "blah_test" (Obj.magic ( C_int 4)) ) = 4);
  assert (get_int (( invoke ( i ) ) "spam_test" (Obj.magic ( C_int 5)) ) = 5);
  assert (get_int (( invoke ( i ) ) "groki_test" (Obj.magic ( C_int 6)) ) = 6);
  assert (get_int (( invoke ( d ) ) "blah_test" (Obj.magic ( C_int 7)) ) = 7);
  assert (get_int (( invoke ( d ) ) "spam" (Obj.magic ( C_int 8)) ) = 8);
  assert (get_int (( invoke ( d ) ) "grok_test" (Obj.magic ( C_int 9)) ) = 9)
;;
