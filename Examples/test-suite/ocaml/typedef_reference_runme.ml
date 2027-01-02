open Swig
open Typedef_reference

let _ =
  let i = _copy_intp (Obj.magic ( C_int 2)) in
  assert (get_int (_somefunc (Obj.magic ( i)) ) = 2);
  assert (_delete_intp (Obj.magic ( i)) = C_void);
  let i = _copy_intp (Obj.magic ( C_int 3)) in
  assert (get_int (_otherfunc (Obj.magic ( i)) ) = 3);
  assert (_delete_intp (Obj.magic ( i)) = C_void);
;;
