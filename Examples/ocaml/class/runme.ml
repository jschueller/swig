(* file: runme.ml

 This file illustrates the proxy class C++ interface generated
 by SWIG. *)

open Swig
open Example

let repr o =
  Printf.sprintf "<%s at %#x>" (get_string (( invoke ( o ) ) ":classof" (Obj.magic C_void) )) (get_int (( invoke ( o ) ) "&" (Obj.magic C_void) ))

(* ----- Object creation ----- *)

let _ = print_endline "Creating some objects:"
let c = new_Circle (Obj.magic ( C_int 10))
let _ = Printf.printf "    Created circle %s\n" (repr c)
let s = new_Square (Obj.magic ( C_int 10))
let _ = Printf.printf "    Created square %s\n" (repr s)

(* ----- Access a static member ----- *)

let _ = Printf.printf "\nA total of %d shapes were created\n" (get_int (_Shape_nshapes (Obj.magic C_void) ))

(* ----- Member data access ----- *)

(* Set the location of the object *)

let _ = ( invoke ( c ) ) "[x]" (Obj.magic ( C_int 20))
let _ = ( invoke ( c ) ) "[y]" (Obj.magic ( C_int 30))

let arg = C_float (-10.)
let _ = ( invoke ( s ) ) "[x]" (Obj.magic ( arg))
let _ = ( invoke ( s ) ) "[y]" (Obj.magic ( C_int 5))

let _ = print_endline "\nHere is their current position:"
let _ = Printf.printf "    Circle = (%f, %f)\n" (get_float (( invoke ( c ) ) "[x]" (Obj.magic C_void) )) (get_float (( invoke ( c ) ) "[y]" (Obj.magic C_void) ))
let _ = Printf.printf "    Square = (%f, %f)\n" (get_float (( invoke ( s ) ) "[x]" (Obj.magic C_void) )) (get_float (( invoke ( s ) ) "[y]" (Obj.magic C_void) ))

(* ----- Call some methods ----- *)

let _ = print_endline "\nHere are some properties of the shapes:"

let _ = List.iter (fun o ->
  Printf.printf "    %s\n" (repr o);
  Printf.printf "        area      =  %f\n" (get_float (( invoke ( o ) ) "area" (Obj.magic C_void) ));
  Printf.printf "        perimeter =  %f\n" (get_float (( invoke ( o ) ) "perimeter" (Obj.magic C_void) ))
  ) [c; s]

let _ = print_endline "\nGuess I'll clean up now"

(* Note: this invokes the virtual destructor *)
let _ = ( invoke ( c ) ) "~" (Obj.magic C_void)
let _ = ( invoke ( s ) ) "~" (Obj.magic C_void)

let _ = Printf.printf "%d shapes remain\n" (get_int (_Shape_nshapes (Obj.magic C_void) ))
let _ = print_endline "Goodbye"
