open Swig
open Sizet

let _ =
  let s = C_int64 2000L in
  assert (get_int (_test1 (Obj.magic ( s)) ) = 2000);
  assert (get_int (_test2 (Obj.magic ( s)) ) = 2000);
  assert (get_int (_test3 (Obj.magic ( s)) ) = 2000);
  assert (get_int (_test4 (Obj.magic ( s)) ) = 2000);
;;
