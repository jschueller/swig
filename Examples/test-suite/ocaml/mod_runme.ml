open Swig
open Mod_a
open Mod_b

let c = new_C (Obj.magic C_void)
let d = new_D (Obj.magic C_void)
let _ = ( invoke ( d ) ) "DoSomething" (Obj.magic ( c))
