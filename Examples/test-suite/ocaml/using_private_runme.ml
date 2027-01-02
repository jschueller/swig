open Swig
open Using_private

let _ =
  let f = new_FooBar (Obj.magic C_void) in
  let _ = ( invoke ( f ) ) "[x]" (Obj.magic ( C_int 3)) in
  assert (get_int (( invoke ( f ) ) "blah" (Obj.magic ( C_int 4)) ) = 4);
  assert (get_int (( invoke ( f ) ) "defaulted" (Obj.magic C_void) ) = -1);
  assert (get_int (( invoke ( f ) ) "defaulted" (Obj.magic ( C_int 222)) ) = 222)
;;
