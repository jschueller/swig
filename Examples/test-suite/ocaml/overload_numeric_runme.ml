open Swig
open Overload_numeric

let _ =
  let n = new_Nums (Obj.magic C_void) in
  let arg = C_char 'c' in
  assert (get_string (( invoke ( n ) ) "over" (Obj.magic ( arg)) ) = "signed char");
  let arg = C_short 2 in
  assert (get_string (( invoke ( n ) ) "over" (Obj.magic ( arg)) ) = "short");
  assert (get_string (( invoke ( n ) ) "over" (Obj.magic ( C_int 2)) ) = "int");
  let arg = C_float 2. in
  assert (get_string (( invoke ( n ) ) "over" (Obj.magic ( arg)) ) = "float");
  assert (get_string (( invoke ( n ) ) "over" (Obj.magic ( C_double 2.)) ) = "double")
;;
