open Swig
open Dynamic_cast

let f = new_Foo (Obj.magic C_void)
let b = new_Bar (Obj.magic C_void)

let x = ( invoke ( f ) ) "blah" (Obj.magic C_void)
let y = ( invoke ( b ) ) "blah" (Obj.magic C_void)
let _ = assert (get_string (_do_test (Obj.magic ( y)) ) = "Bar::test")
