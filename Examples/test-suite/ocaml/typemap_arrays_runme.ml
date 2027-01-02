open Swig
open Typemap_arrays

let _ = assert (get_int (_sumA (Obj.magic ( C_int 0)) ) = 60)
let _ = assert (get_int (_gridSize (Obj.magic ( C_int 0)) ) = 12)
let _ = assert (get_int (_rowSize (Obj.magic ( C_int 0)) ) = 6)
