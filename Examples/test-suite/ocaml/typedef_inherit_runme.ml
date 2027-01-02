open Swig
open Typedef_inherit

let _ =
  let a = new_Foo (Obj.magic C_void) and b = new_Bar (Obj.magic C_void) in
  assert (get_string (_do_blah (a) ) = "Foo::blah");
  assert (get_string (_do_blah (b) ) = "Bar::blah");
  let c = new_Spam (Obj.magic C_void) and d = new_Grok (Obj.magic C_void) in
  assert (get_string (_do_blah2 (c) ) = "Spam::blah");
  assert (get_string (_do_blah2 (d) ) = "Grok::blah");
  assert (get_string (( invoke ( d ) ) "far1" (Obj.magic C_void) ) = "Spam::far1")
;;
