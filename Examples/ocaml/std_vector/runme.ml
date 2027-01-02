(* This example was mostly lifted from the guile example directory *)

open Swig
open Example

let with_vector v f =
  for i = 0 to (get_int ((( invoke ( v ) ) "size" (Obj.magic C_void)) )) - 1 do
    f v i
  done

let print_DoubleVector v =
  begin
    with_vector v
      (fun v i ->
	 print_float (get_float ((( invoke ( v ) ) "[]" ( C_list [C_int (i ) ] )) )) ;
	 print_string " ") ;
    print_endline ""
  end

(* Call average with a Ocaml array... *)

let v = new_DoubleVector (Obj.magic C_void)
let rec fill_dv v x =
  if x < 0.0001 then v else
    begin
      ignore(( invoke ( v ) ) "push_back" (Obj.magic ( (C_float (x ))))) ;
      fill_dv v (x *. x)
    end
let _ = fill_dv v 0.999
let _ = print_DoubleVector v
let u = new_IntVector (Obj.magic C_void)
let _ = for i = 1 to 4 do
  ignore(( invoke ( u ) ) "push_back" (Obj.magic ( (C_int (i )))))
done
let _ = (print_float (get_float ((_average u) )) ; print_newline ())
