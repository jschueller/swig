open Swig
open Li_std_vector

let _ =
  let iv = new_IntVector (Obj.magic C_void) in
  assert (get_bool (( invoke ( iv ) ) "empty" (Obj.magic C_void) ));
  assert ((get_int (( invoke ( iv ) ) "size" (Obj.magic C_void) )) = 0);
  ignore (( invoke ( iv ) ) "push_back" (Obj.magic ( C_int 123)));
  assert ((get_bool (( invoke ( iv ) ) "empty" (Obj.magic C_void) )) = false);
  assert ((get_int (( invoke ( iv ) ) "size" (Obj.magic C_void) )) = 1);
  assert ((get_int (( invoke ( iv ) ) "[]" (Obj.magic ( C_int 0)) )) = 123);
  ignore (( invoke ( iv ) ) "clear" (Obj.magic C_void));
  assert (get_bool (( invoke ( iv ) ) "empty" (Obj.magic C_void) ));
  assert ((get_int (( invoke ( iv ) ) "size" (Obj.magic C_void) )) = 0);
;;

let _ =
  let rv = new_RealVector (Obj.magic C_void) in
  ignore (( invoke ( rv ) ) "push_back" (Obj.magic ( C_double 100.)));
  ignore (( invoke ( rv ) ) "push_back" (Obj.magic ( C_double 200.)));
  assert ((get_float (( invoke ( rv ) ) "[]" (Obj.magic ( C_int 0)) )) = 100.);
  assert ((get_float (( invoke ( rv ) ) "[]" (Obj.magic ( C_int 1)) )) = 200.);
;;
