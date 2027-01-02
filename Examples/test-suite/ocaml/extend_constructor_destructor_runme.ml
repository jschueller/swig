open Swig
open Extend_constructor_destructor

let check o v =
  assert ((get_int (( invoke ( o ) ) "[ivar]" (Obj.magic C_void) )) = v);
  ignore (( invoke ( o ) ) "~" (Obj.magic C_void));
  assert ((get_int (_globalVar (Obj.magic C_void) )) = -v)

let ctors = [new_AStruct; new_BStruct; new_CStruct; new_DStruct; new_EStruct;
             new_FStruct; new_GStruct]

let _  = List.iteri (fun i c -> let j = succ i in check (c (C_int j)) j) ctors
