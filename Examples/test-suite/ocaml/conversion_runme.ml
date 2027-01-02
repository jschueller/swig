open Swig
open Conversion

let _ =
  let bar = new_Bar (Obj.magic C_void) in
  assert (get_string (( invoke ( bar ) ) ":classof" (Obj.magic C_void) ) = "Bar");
  let foo = ( invoke ( bar ) ) "toFoo" (Obj.magic C_void) in
  assert (get_string (( invoke ( foo ) ) ":classof" (Obj.magic C_void) ) = "Foo");
;;
