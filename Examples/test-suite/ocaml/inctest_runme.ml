open Swig
open Inctest

let _ = new_A (Obj.magic C_void)
let _ = new_B (Obj.magic C_void)
let _ = assert (get_int (_importtest1 (Obj.magic ( C_int 5)) ) = 15)
let _ = assert (get_string (_importtest2 (Obj.magic ( C_string "black")) ) = "white")
