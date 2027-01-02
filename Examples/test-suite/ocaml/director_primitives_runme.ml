open Swig
open Director_primitives

let many_parms_args = ref C_void

let director_primitives_MyBase ob meth args =
  match meth with
    | "IntMethod" ->
      (match args with
         | C_list [ x ] -> x
         | _ -> raise (Failure meth))
    | "EnumMethod" ->
      (match args with
         | C_list [ C_enum `HShadowSoft ] -> C_enum `HShadowHard
         | C_list [ C_enum `HShadowNone ] -> C_enum `HShadowNone
         | _ -> raise (Failure meth))
    | "ManyParmsMethod" -> many_parms_args := args; C_void
    | _ -> (invoke ob) meth args

let _ =
  let caller = new_Caller (Obj.magic C_void) in
  let d = new_derived_object new_Base (director_primitives_MyBase) (Obj.magic ( C_double 100.0)) in
  ignore (( invoke ( caller ) ) "set" (Obj.magic ( d)));
  assert (get_int (( invoke ( caller ) ) "IntMethodCall" (Obj.magic ( (C_int (-123)))) ) = -123);
  assert (( invoke ( caller ) ) "EnumMethodCall" (Obj.magic ( (C_enum `HShadowSoft))) = C_enum `HShadowHard);
  assert (( invoke ( caller ) ) "EnumMethodCall" (Obj.magic ( (C_enum `HShadowNone))) = C_enum `HShadowNone);
  ignore (( invoke ( caller ) ) "ManyParmsMethodCall" (Obj.magic ( C_list [ (C_bool true) ; (C_int (-123)) ; (C_int 123) ; (C_double 123.5) ; C_string "test string" ; C_string "another string" ; (C_enum `HShadowHard) ])));
  (match !many_parms_args with
     | C_list [ _; _; _; _; _; _; h ] -> assert (h = C_enum `HShadowHard)
     | _ -> assert false);
  ignore (( invoke ( caller ) ) "reset" (Obj.magic C_void));
  let b = new_Base (Obj.magic ( C_double 200.0)) in
  ignore (( invoke ( caller ) ) "set" (Obj.magic ( b)));
  assert (( invoke ( caller ) ) "EnumMethodCall" (Obj.magic ( (C_enum `HShadowSoft))) = C_enum `HShadowSoft);
  ignore (( invoke ( caller ) ) "reset" (Obj.magic C_void));
;;
