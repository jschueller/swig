open Swig
open Director_unroll

let director_unroll_MyFoo ob meth args =
  match meth with
    | "ping" -> C_string "MyFoo::ping()"
    | _ -> (invoke ob) meth args

let a = new_derived_object
  new_Foo (director_unroll_MyFoo) (Obj.magic C_void)

let b = new_Bar (Obj.magic C_void)
let _ = ( invoke ( b ) ) "set" (Obj.magic ( a))
let c = ( invoke ( b ) ) "get" (Obj.magic C_void)
let _ = assert ((get_int (( invoke ( a ) ) "&" (Obj.magic C_void) )) = (get_int (( invoke ( c ) ) "&" (Obj.magic C_void) )))
