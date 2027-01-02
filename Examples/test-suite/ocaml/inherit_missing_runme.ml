open Swig
open Inherit_missing

let _ =
  let a = _new_Foo (Obj.magic C_void) and b = new_Bar (Obj.magic C_void) and c = new_Spam (Obj.magic C_void) in
  assert (get_string (_do_blah (Obj.magic ( a)) ) =  "Foo::blah");
  assert (get_string (_do_blah (Obj.magic ( b)) ) =  "Bar::blah");
  assert (get_string (_do_blah (Obj.magic ( c)) ) =  "Spam::blah");
  assert (_delete_Foo (Obj.magic ( a)) =  C_void)
;;
