open Swig
open Extend

let _ =
  let base1 = new_Base (Obj.magic C_void) and base2 = new_Base (Obj.magic ( C_int 10)) in
  assert ((get_int (( invoke ( base1 ) ) "[value]" (Obj.magic C_void) )) = 0);
  assert ((get_int (( invoke ( base2 ) ) "[value]" (Obj.magic C_void) )) = 10);
  let cint = C_int 5 in
  assert ((get_int (( invoke ( base1 ) ) "method" (Obj.magic ( cint)) )) = 5);
  assert ((get_int (_Base_zeroVal (Obj.magic C_void) )) = 0);
  assert ((get_int (( invoke ( base2 ) ) "currentValue" (Obj.magic C_void) )) = 10);
  let cint = C_int 7 in
  assert ((get_int (( invoke ( base2 ) ) "extendmethod" (Obj.magic ( cint)) )) = 14);
;;

let _ =
  let der1 = new_Derived (Obj.magic ( C_int 0)) and der2 = new_Derived (Obj.magic ( C_int 17)) in
  assert ((get_int (( invoke ( der1 ) ) "[value]" (Obj.magic C_void) )) = 0);
  let cint = C_int 5 in
  assert ((get_int (( invoke ( der1 ) ) "method" (Obj.magic ( cint)) )) = 10);
  assert ((get_int (( invoke ( der2 ) ) "[value]" (Obj.magic C_void) )) = 34);
  let cfloat = C_float 200. in
  ignore (( invoke ( der2 ) ) "[extendval]" (Obj.magic ( cfloat)));
  assert (abs_float ((get_float (( invoke ( der2 ) ) "[actualval]" (Obj.magic C_void) )) -. 2.) < 0.001);
  assert (abs_float ((get_float (( invoke ( der2 ) ) "[extendval]" (Obj.magic C_void) )) -. 200.) < 0.001);
;;
