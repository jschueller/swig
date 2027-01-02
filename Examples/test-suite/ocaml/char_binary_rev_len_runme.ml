open Swig
open Char_binary_rev_len

let _ =
  let t = new_Test (Obj.magic C_void) in
  assert (get_int (( invoke ( t ) ) "strlen" (Obj.magic ( C_string "hile")) ) = 4);
  assert (get_int (( invoke ( t ) ) "strlen" (Obj.magic ( C_string "hil\x00")) ) = 4);
  let t2 = new_Test (Obj.magic ( C_string "hile")) in
  assert (get_int (( invoke ( t2 ) ) "getisize" (Obj.magic C_void) ) = 4);
  assert (get_int (( invoke ( t2 ) ) "strlen" (Obj.magic ( C_string "hil\x00a")) ) = 5);
;;
