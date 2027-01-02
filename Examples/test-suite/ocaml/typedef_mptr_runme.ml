open Swig
open Typedef_mptr

let _ =
  let f = new_Foo (Obj.magic C_void) in
  let args = C_list [ C_int 2 ; C_int 1 ; _add (Obj.magic C_void) ] in
  assert (get_int (( invoke ( f ) ) "do_op" (Obj.magic ( args)) ) = 3);
  let args = C_list [ C_int 2 ; C_int 1 ; _sub (Obj.magic C_void) ] in
  assert (get_int (( invoke ( f ) ) "do_op" (Obj.magic ( args)) ) = 1);

  assert (_do_op (C_list [ f ; C_int 2 ; C_int 1 ; _add (Obj.magic C_void) ]) = C_int 3);
  assert (_do_op (C_list [ f ; C_int 2 ; C_int 1 ; _sub (Obj.magic C_void) ]) = C_int 1);
;;
