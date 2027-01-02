open Swig
open Director_ignore

let _DIgnoresDerived ob meth args =
  match meth with
    | "OverloadedMethod" -> C_int 0
    | _ -> (invoke ob) meth args

let a =new_derived_object new_DIgnores (_DIgnoresDerived) (Obj.magic C_void)
let _ = assert (get_int (( invoke ( a ) ) "Triple" (Obj.magic ( C_int 5)) ) = 15)

let _DAbstractIgnoresDerived ob meth args =
  match meth with
    | "OverloadedMethod" -> C_int 0
    | _ -> (invoke ob) meth args

let a = new_derived_object new_DAbstractIgnores (_DAbstractIgnoresDerived) (Obj.magic C_void)
let _ = assert (get_int (( invoke ( a ) ) "Quadruple" (Obj.magic ( C_int 5)) ) = 20)

let _DTemplateTwoParmsIgnoresDerived ob meth args = (invoke ob) meth args

let a = new_derived_object new_DTemplateTwoParmsIgnoresIntDouble (_DTemplateTwoParmsIgnoresDerived) (Obj.magic C_void)
let _ = assert (get_int (( invoke ( a ) ) "Quadruple" (Obj.magic ( C_int 5)) ) = 20)
