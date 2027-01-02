(* runme.ml *)

open Swig
open Example

(* Call our gcd() function *)

exception NoReturn

let x = C_int (42 )
let y = C_int (105 )
let g = get_int (_gcd (Obj.magic ( C_list [ x ; y ])) )
let _ = Printf.printf "The gcd of %d and %d is %d\n" (get_int (x )) (get_int (y )) g

(* Manipulate the Foo global variable *)

(* Output its current value *)
let _ = Printf.printf "Foo = %f\n" (get_float (_Foo (Obj.magic C_void) ))

(* Change its value *)
let _ = _Foo (Obj.magic ( C_double 3.1415926))

(* See if the change took effect *)
let _ = Printf.printf "Foo = %f\n" (get_float (_Foo (Obj.magic C_void) ))









