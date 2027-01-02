open Swig
open Extend_template

let f = new_Foo_0 (Obj.magic C_void)
let _ =
  assert((get_int (( invoke ( f ) ) "test1" (Obj.magic ( C_int 37)) )) = 37);
  assert((get_int (( invoke ( f ) ) "test2" (Obj.magic ( C_int 42)) )) = 42);
;;
