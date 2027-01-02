open Swig
open Rename_predicates

let _ =
  let r = new_RenamePredicates (Obj.magic ( C_int 123)) in
  assert (( invoke ( r ) ) "MF_member_function" (Obj.magic C_void) = C_void);
  assert (_RenamePredicates_MF_static_member_function (Obj.magic C_void) = C_void);
  assert (( invoke ( r ) ) "MF_member_function" (Obj.magic C_void) = C_void);
  assert (( invoke ( r ) ) "MF_extend_function_before" (Obj.magic C_void) = C_void);
  assert (( invoke ( r ) ) "MF_extend_function_after" (Obj.magic C_void) = C_void);
  assert (_GF_global_function (Obj.magic C_void) = C_void);

  assert (get_int (( invoke ( r ) ) "[MV_member_variable]" (Obj.magic C_void) ) = 123);
  assert (( invoke ( r ) ) "[MV_member_variable]" (Obj.magic ( C_int 1234)) = C_void);
  assert (get_int (( invoke ( r ) ) "[MV_member_variable]" (Obj.magic C_void) ) = 1234);

  assert (get_int (_RenamePredicates_MV_static_member_variable (Obj.magic C_void) ) = 456);
  assert (get_int (_RenamePredicates_MV_static_member_variable (Obj.magic ( C_int 4567)) ) = 4567);
  assert (get_int (_RenamePredicates_MV_static_member_variable (Obj.magic C_void) ) = 4567);

  assert (get_int (_GV_global_variable (Obj.magic C_void) ) = 789);
  assert (get_int (_GV_global_variable (Obj.magic ( C_int 7890)) ) = 7890);
  assert (get_int (_GV_global_variable (Obj.magic C_void) ) = 7890);

  assert (_UC_UPPERCASE (Obj.magic C_void) = C_void);
  assert (_LC_lowercase (Obj.magic C_void) = C_void);
  assert (_TI_Title (Obj.magic C_void) = C_void);
  assert (_FU_FirstUpperCase (Obj.magic C_void) = C_void);
  assert (_FL_firstLowerCase (Obj.magic C_void) = C_void);
  assert (_CA_CamelCase (Obj.magic C_void) = C_void);
  assert (_LC_lowerCamelCase (Obj.magic C_void) = C_void);
  assert (_UC_under_case_it (Obj.magic C_void) = C_void);

  let ex = new_ExtendCheck (Obj.magic C_void) in
  assert (( invoke ( ex ) ) "MF_real_member1" (Obj.magic C_void) = C_void);
  assert (( invoke ( ex ) ) "MF_real_member2" (Obj.magic C_void) = C_void);
  assert (( invoke ( ex ) ) "EX_EXTENDMETHOD1" (Obj.magic C_void) = C_void);
  assert (( invoke ( ex ) ) "EX_EXTENDMETHOD2" (Obj.magic C_void) = C_void);
  assert (( invoke ( ex ) ) "EX_EXTENDMETHOD3" (Obj.magic C_void) = C_void)
;;
