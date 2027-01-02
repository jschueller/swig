open Swig
open Template_inherit

let _ =
  let a = new_FooInt (Obj.magic C_void) and b = new_FooDouble (Obj.magic C_void) and c = new_BarInt (Obj.magic C_void)
  and d = new_BarDouble (Obj.magic C_void) and e = new_FooUInt (Obj.magic C_void) and f = new_BarUInt (Obj.magic C_void) in
  assert (get_string (( invoke ( a ) ) "blah" (Obj.magic C_void) ) = "Foo");
  assert (get_string (( invoke ( b ) ) "blah" (Obj.magic C_void) ) = "Foo");
  assert (get_string (( invoke ( e ) ) "blah" (Obj.magic C_void) ) = "Foo");
  assert (get_string (( invoke ( c ) ) "blah" (Obj.magic C_void) ) = "Bar");
  assert (get_string (( invoke ( d ) ) "blah" (Obj.magic C_void) ) = "Bar");
  assert (get_string (( invoke ( f ) ) "blah" (Obj.magic C_void) ) = "Bar");
  assert (get_string (( invoke ( c ) ) "foomethod" (Obj.magic C_void) ) = "foomethod");
  assert (get_string (( invoke ( d ) ) "foomethod" (Obj.magic C_void) ) = "foomethod");
  assert (get_string (( invoke ( f ) ) "foomethod" (Obj.magic C_void) ) = "foomethod");
  assert (get_string (_invoke_blah_int (Obj.magic ( a)) ) = "Foo");
  assert (get_string (_invoke_blah_int (Obj.magic ( c)) ) = "Bar");
  assert (get_string (_invoke_blah_double (Obj.magic ( b)) ) = "Foo");
  assert (get_string (_invoke_blah_double (Obj.magic ( d)) ) = "Bar");
  assert (get_string (_invoke_blah_uint (Obj.magic ( e)) ) = "Foo");
  assert (get_string (_invoke_blah_uint (Obj.magic ( f)) ) = "Bar")
;;
