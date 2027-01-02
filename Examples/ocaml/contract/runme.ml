open Swig
open Example

let _ = print_endline "This won't throw."
let _ = Printf.printf "Cos 1.0 is %f\n" (get_float (_cos (Obj.magic ( C_double 1.0)) ))
let _ = print_endline "This will throw."
let _ =
  try
    Printf.printf "Cos 5.0 is %f\n" (get_float (_cos (Obj.magic ( C_double 5.0)) ))
  with Failure s ->
    print_endline s ;
    print_endline "Exception thrown."
