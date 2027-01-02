open Swig
open Memberin_extend

let _ =
  let em1 = new_ExtendMe (Obj.magic C_void) and em2 = new_ExtendMe (Obj.magic C_void) in
  assert (( invoke ( em1 ) ) "[thing]" (Obj.magic ( C_string "em1thing")) = C_void);
  assert (( invoke ( em2 ) ) "[thing]" (Obj.magic ( C_string "em2thing")) = C_void);
  assert (get_string (( invoke ( em1 ) ) "[thing]" (Obj.magic C_void) ) = "em1thing");
  assert (get_string (( invoke ( em2 ) ) "[thing]" (Obj.magic C_void) ) = "em2thing");
;;
