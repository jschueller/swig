open Swig
open Template_ref_type

let xr = new_XC (Obj.magic C_void)
let y = new_Y (Obj.magic C_void)
let _ = ( invoke ( y ) ) "find" (Obj.magic ( xr))
