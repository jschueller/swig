open Swig
open Global_ns_arg

let _ = assert ((get_int (_foo (Obj.magic ( C_int 1)) )) = 1)
let _ = assert ((get_int (_bar_fn (Obj.magic C_void) )) = 1)
