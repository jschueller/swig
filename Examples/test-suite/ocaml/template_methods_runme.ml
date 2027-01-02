open Swig
open Template_methods

let _ =
  let num = C_float 1. in
  assert (get_int (_convolve1Bool (Obj.magic C_void) ) = 0);
  assert (_convolve1Bool (Obj.magic ( C_bool true)) = C_void);
  assert (get_int (_convolve2Float (Obj.magic C_void) ) = 0);
  assert (_convolve3FloatRenamed (Obj.magic ( num)) = C_void);
  assert (get_int (_convolve4Float (Obj.magic C_void) ) = 0);
  assert (_convolve4FloatRenamed (Obj.magic ( num)) = C_void);
  assert (get_int (_convolve5FloatRenamed (Obj.magic C_void) ) = 0);
  assert (_convolve5FloatRenamed (Obj.magic ( num)) = C_void);

  let k = new_Klass (Obj.magic C_void) in
  assert (get_bool (( invoke ( k ) ) "KlassTMethodBoolRenamed" (Obj.magic ( C_bool true)) ) = true);
  assert (( invoke ( k ) ) "KlassTMethodBool" (Obj.magic C_void) = C_void);
  assert (get_bool (_Klass_KlassStaticTMethodBoolRenamed (Obj.magic ( C_bool true)) ) = true);
  assert (_Klass_KlassStaticTMethodBool (Obj.magic C_void) = C_void);

  let clay = new_Clay (Obj.magic C_void) in
  assert (get_bool (( invoke ( clay ) ) "ClayBoolRenamed_cmethod" (Obj.magic ( C_bool true)) ) = true);
  assert (( invoke ( clay ) ) "ClayCMethodBool" (Obj.magic C_void) = C_void);
  assert (get_bool (_Clay_ClayBoolStaticRenamed_staticcmethod (Obj.magic ( C_bool true)) ) = true);
  assert (_Clay_ClayStaticCMethodBool (Obj.magic C_void) = C_void);

  assert (get_int (( invoke ( clay ) ) "ClayIntRenamed_cmethod" (Obj.magic ( C_int 99)) ) = 99);
  assert (( invoke ( clay ) ) "ClayIntRenamed_cmethod" (Obj.magic C_void) = C_void);
  assert (get_int (_Clay_ClayIntStaticRenamed_staticcmethod (Obj.magic ( C_int 88)) ) = 88);
  assert (_Clay_ClayIntStaticRenamed_staticcmethod (Obj.magic C_void) = C_void);

  let cp = new_ComponentProperties (Obj.magic C_void) in
  assert (( invoke ( cp ) ) "adda" (Obj.magic ( C_list [ C_string "key1" ; C_string "val1" ; C_string "key2" ; C_double 22.2 ])) = C_void);
  assert (( invoke ( cp ) ) "adda" (Obj.magic ( C_list [ C_string "key1" ; C_string "val1" ; C_string "key2" ; C_string "val2" ; C_string "key3" ; C_string "val3" ])) = C_void);
  assert (( invoke ( cp ) ) "adda" (Obj.magic ( C_list [ C_string "key1" ; C_int 1 ; C_string "key2" ; C_int 2 ; C_string "key3" ; C_int 3 ])) = C_void)
;;
