open Swig
open Special_variable_macros

let _ =
  let name = new_Name (Obj.magic C_void) in
  assert (get_string (_testFred (Obj.magic ( name)) ) = "none");
  assert (get_string (_testJack (Obj.magic ( name)) ) = "$specialname");
  assert (get_string (_testJill (Obj.magic ( name)) ) = "jilly");
  assert (get_string (_testMary (Obj.magic ( name)) ) = "SWIGTYPE_p_NameWrap");
  assert (get_string (_testJames (Obj.magic ( name)) ) = "SWIGTYPE_Name");
  assert (get_string (_testJim (Obj.magic ( name)) ) = "multiname num");
  let arg = new_PairIntBool (Obj.magic ( C_list [ C_int 10 ; C_bool false ])) in
  assert (get_int (_testJohn (Obj.magic ( arg)) ) = 123);
  assert (get_string (_makeStringInt (Obj.magic ( C_list [ C_string "stringint" ; C_int 999 ])) ) = "stringint");
  assert (get_string (_provideStringInt (Obj.magic ( C_int 999)) ) = "1000");
  assert (get_int (_shortFunction (Obj.magic ( C_list [ C_int 1 ; C_int 1 ])) ) = (200*2 + 200*3));
;;
