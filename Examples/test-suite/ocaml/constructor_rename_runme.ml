open Swig
open Constructor_rename

let x = new_RenamedConstructor (Obj.magic C_void)
let _ = assert ((get_string (( invoke ( x ) ) ":classof" (Obj.magic C_void) )) = "Foo")
