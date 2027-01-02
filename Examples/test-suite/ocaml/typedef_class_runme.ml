open Swig
open Typedef_class

let a = new_RealA (Obj.magic C_void)
let _ = ( invoke ( a ) ) "[a]" (Obj.magic ( C_int 3))

let b = new_B (Obj.magic C_void)
let _ = assert (get_int (( invoke ( b ) ) "testA" (Obj.magic ( a)) ) = 3)

let bb = new_BB (Obj.magic C_void)
let bb2 = new_BB (Obj.magic ( C_int 2))
let _ = assert (get_int (( invoke ( bb ) ) "aa_method" (Obj.magic ( C_double 1.)) ) = 0)
let bbb = new_BBB (Obj.magic C_void)
