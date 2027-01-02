open Swig
open Member_funcptr_galore

let _ =
  let m = new_MemberFuncPtrs (Obj.magic C_void) in
  let cc1 = _cc1 (Obj.magic C_void) in
  let cc7 = _cc7 (Obj.magic C_void) in
  let pp1 = _pp1 (Obj.magic C_void) in
  let cc5 = _cc5 (Obj.magic C_void) in
  let pp5 = _pp5 (Obj.magic C_void) in
  assert (get_int (( invoke ( m ) ) "aaa1" (Obj.magic ( cc1)) ) = 0);
  assert (get_int (( invoke ( m ) ) "aaa6" (Obj.magic ( cc1)) ) = 0);
  assert (get_int (( invoke ( m ) ) "aaa7" (Obj.magic ( cc1)) ) = 0);
  assert (get_int (( invoke ( m ) ) "aaa1" (Obj.magic ( cc7)) ) = 0);
  assert (get_int (( invoke ( m ) ) "aaa7" (Obj.magic ( cc7)) ) = 0);
  assert (get_int (( invoke ( m ) ) "bbb7" (Obj.magic ( pp1)) ) = 0);
  assert (get_int (( invoke ( m ) ) "aaa5" (Obj.magic ( cc5)) ) = 0);
  assert (get_int (( invoke ( m ) ) "bbb5" (Obj.magic ( pp5)) ) = 0);
  let add_by_value = _ADD_BY_VALUE (Obj.magic C_void) in
  assert (get_int (_call1 (Obj.magic ( C_list [ add_by_value ; C_int 1 ; C_int 2 ])) ) = 3);
  (try
    ignore (( invoke ( m ) ) "aaa7" (Obj.magic ( pp1))); assert false
  with Failure _ -> ());
  (* A non-const reference to a member pointer takes a pointer to a member pointer, not a member pointer *)
  (try
    ignore (( invoke ( m ) ) "aaa5" (Obj.magic ( cc1))); assert false
  with Failure _ -> ());
  (try
    ignore (( invoke ( m ) ) "bbb5" (Obj.magic ( pp1))); assert false
  with Failure _ -> ());
  (try
    ignore (( invoke ( m ) ) "bbb3" (Obj.magic ( pp1))); assert false
  with Failure _ -> ());
  try
    ignore (( invoke ( m ) ) "bbb7" (Obj.magic ( cc1))); assert false
  with Failure _ -> ()
;;
