open Swig
open Li_cdata_cpp

let _ =
  let s = "ABC\x20abc" in
  let m = _malloc (Obj.magic ( C_int 256)) in
  let _ = _memmove (Obj.magic ( C_list [ m ; (C_string s) ])) in
  let ss = get_string (_cdata (Obj.magic ( C_list [ m ; C_int 7 ])) ) in
  assert (ss = "ABC abc");
;;
