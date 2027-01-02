open Swig
open Using1

let _ = assert (get_int (_spam (Obj.magic ( C_int 37)) ) = 37)
