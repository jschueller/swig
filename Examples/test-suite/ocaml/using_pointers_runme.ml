open Swig
open Using_pointers

let f = new_FooBar (Obj.magic C_void)
let _ = try
  ignore (( invoke ( f ) ) "exception_spec" (Obj.magic ( C_int 1))); assert false
with Failure _ -> ()
let _ = try
  ignore (( invoke ( f ) ) "exception_spec" (Obj.magic ( C_int 2))); assert false
with Failure _ -> ()
