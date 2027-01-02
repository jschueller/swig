open Swig
open Newobject2

let _ =
  assert (get_int (_fooCount (Obj.magic C_void) ) = 0);
  let foo1 = _makeFoo (Obj.magic C_void) in
  assert (get_int (_fooCount (Obj.magic C_void) ) = 1);
  assert (_do_stuff (Obj.magic ( foo1)) = C_void);
  let foo2 = _makeFoo (Obj.magic C_void) in
  assert (get_int (_fooCount (Obj.magic C_void) ) = 2);
  assert (_do_stuff (Obj.magic ( foo2)) = C_void);
  ignore (( invoke ( foo1 ) ) "~" (Obj.magic C_void));
  assert (get_int (_fooCount (Obj.magic C_void) ) = 1);
  ignore (( invoke ( foo2 ) ) "~" (Obj.magic C_void));
  assert (get_int (_fooCount (Obj.magic C_void) ) = 0)
;;
