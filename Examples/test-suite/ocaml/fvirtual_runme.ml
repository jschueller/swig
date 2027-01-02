open Swig
open Fvirtual

let _ =
  let sw = new_NodeSwitch (Obj.magic C_void) and n = new_Node (Obj.magic C_void) in
  assert (get_int (( invoke ( n ) ) "addChild" (Obj.magic ( n)) ) = 1);
  assert (get_int (( invoke ( sw ) ) "addChild" (Obj.magic ( n)) ) = 2);
  assert (get_int (( invoke ( sw ) ) "addChild" (Obj.magic ( sw)) ) = 2);
  assert (get_int (( invoke ( sw ) ) "addChild" (Obj.magic ( C_list [ n ; C_bool false ])) ) = 3)
;;
