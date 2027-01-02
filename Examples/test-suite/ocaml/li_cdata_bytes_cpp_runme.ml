open Swig
open Li_cdata_bytes_cpp

let m = _predefStr (Obj.magic C_void);;
let s = get_string (_cdata (Obj.magic ( C_list [ m ; C_int 512 ])) );;

for i = 0 to 255 do
  let c = (String.get s i) in
  let v = (Char.code c) in
  assert (v = i);
  let i2 = i + 256 in
  let c2 = (String.get s i2) in
  let v2 = (Char.code c2) in
  assert (v2 = i);
done;;

let s2 = ref ("");;

for i = 0 to 255 do
  let d = 255 - i in
  let c = (Char.chr d) in
  let s0 = (String.make 1 c) in
  s2 := (String.cat !s2 s0);
done;;

let _ =
  let s3 = (String.cat !s2 !s2) in
  let m2 = _malloc (Obj.magic ( C_int 512)) in
  let _ = _memmove (Obj.magic ( C_list [ m2 ; (C_string s3) ])) in
  let r = get_int (_verifyBytes (Obj.magic ( m2)) ) in
  let _ = _free (Obj.magic ( m2)) in
  assert (r = 0);
;;
