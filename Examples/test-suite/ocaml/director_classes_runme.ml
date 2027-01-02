open Swig
open Director_classes

let held = new_DoubleHolder (Obj.magic ( C_double 4.5))

let director_classes_OCamlDerived ob meth args =
  match meth with
    | "Ref" -> held
    | "ConstPtrRef" -> held
    | _ -> (invoke ob) meth args

let director_classes_NotOverridden ob meth args = (invoke ob) meth args

let director_classes_NullRef ob meth args =
  match meth with
    | "Ref" -> C_void
    | _ -> (invoke ob) meth args

let _ =
  let caller = new_Caller (Obj.magic C_void) in
  let dh = new_DoubleHolder (Obj.magic ( C_double 444.555)) in
  let b = new_Base (Obj.magic ( C_double 100.0)) in
  ignore (( invoke ( caller ) ) "set" (Obj.magic ( b)));
  assert (get_float (( invoke ( (( invoke ( caller ) ) "RefCall" (Obj.magic ( dh))) ) ) "[val]" (Obj.magic C_void) ) = 444.555);
  assert (get_float (( invoke ( (( invoke ( caller ) ) "ConstPtrRefCall" (Obj.magic ( dh))) ) ) "[val]" (Obj.magic C_void) ) = 444.555);
  ignore (( invoke ( caller ) ) "reset" (Obj.magic C_void));
  let p = new_derived_object new_Base (director_classes_NotOverridden) (Obj.magic ( C_double 200.0)) in
  ignore (( invoke ( caller ) ) "set" (Obj.magic ( p)));
  assert (get_float (( invoke ( (( invoke ( caller ) ) "ConstPtrRefCall" (Obj.magic ( dh))) ) ) "[val]" (Obj.magic C_void) ) = 444.555);
  ignore (( invoke ( caller ) ) "reset" (Obj.magic C_void));
  let d = new_derived_object new_Base (director_classes_OCamlDerived) (Obj.magic ( C_double 300.0)) in
  ignore (( invoke ( caller ) ) "set" (Obj.magic ( d)));
  assert (get_float (( invoke ( (( invoke ( caller ) ) "RefCall" (Obj.magic ( dh))) ) ) "[val]" (Obj.magic C_void) ) = 4.5);
  assert (get_float (( invoke ( (( invoke ( caller ) ) "ConstPtrRefCall" (Obj.magic ( dh))) ) ) "[val]" (Obj.magic C_void) ) = 4.5);
  ignore (( invoke ( caller ) ) "reset" (Obj.magic C_void));
  let n = new_derived_object new_Base (director_classes_NullRef) (Obj.magic ( C_double 400.0)) in
  ignore (( invoke ( caller ) ) "set" (Obj.magic ( n)));
  (try
    ignore (( invoke ( caller ) ) "RefCall" (Obj.magic ( dh))); assert false
  with Invalid_argument _ -> ());
  ignore (( invoke ( caller ) ) "reset" (Obj.magic C_void))
;;
