open Swig
open Aggregate

let _ =
  assert((get_int (_move (_UP (Obj.magic C_void)) )) = (get_int (_UP (Obj.magic C_void) )));
  assert((get_int (_move (_DOWN (Obj.magic C_void)) )) = (get_int (_DOWN (Obj.magic C_void) )));
  assert((get_int (_move (_LEFT (Obj.magic C_void)) )) = (get_int (_LEFT (Obj.magic C_void) )));
  assert((get_int (_move (_RIGHT (Obj.magic C_void)) )) = (get_int (_RIGHT (Obj.magic C_void) )));
;;

let _ =
  try
    _move(C_int (0 ))
  with Failure _ -> exit 0
let _ = raise (Failure "0 test failed")
