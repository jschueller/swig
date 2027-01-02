open Swig
open Li_std_string

let _ =
  assert (get_string (_test_value (Obj.magic ( C_string "Fee")) ) = "Fee");
  (try
    ignore (_test_value (Obj.magic ( None))); assert false
  with Invalid_argument _ -> ());

  assert (get_string (_test_const_reference (Obj.magic ( C_string "Fee")) ) = "Fee");
  (try
    ignore (_test_const_reference (Obj.magic ( None))); assert false
  with Invalid_argument _ -> ());

  let stringPtr = _test_pointer_out (Obj.magic C_void) in
  ignore (_test_pointer (Obj.magic ( stringPtr)));
  let stringPtr = _test_const_pointer_out (Obj.magic C_void) in
  ignore (_test_const_pointer (Obj.magic ( stringPtr)));
  let stringPtr = _test_reference_out (Obj.magic C_void) in
  ignore (_test_reference (Obj.magic ( stringPtr)));

  (try
    ignore (_test_throw (Obj.magic C_void)); assert false
  with Failure s -> assert (s = "test_throw message"));
  (try
    ignore (_test_const_reference_throw (Obj.magic C_void)); assert false
  with Failure s -> assert (s = "test_const_reference_throw message"));
  assert (get_string (_GlobalString2 (Obj.magic C_void) ) = "global string 2");
  let s = C_string "initial string" in
  ignore (_GlobalString2 (Obj.magic ( s)));
  assert (_GlobalString2 (Obj.magic C_void) = s);
  assert (get_string (_ConstGlobalString (Obj.magic C_void) ) = "const global string");

  let myStructure = new_Structure (Obj.magic C_void) in
  assert (get_string (( invoke ( myStructure ) ) "[MemberString2]" (Obj.magic C_void) ) = "member string 2");
  assert (( invoke ( myStructure ) ) "[MemberString2]" (Obj.magic ( s)) = C_void);
  assert (( invoke ( myStructure ) ) "[MemberString2]" (Obj.magic C_void) = s);
  assert (get_string (( invoke ( myStructure ) ) "[ConstMemberString]" (Obj.magic C_void) ) = "const member string");

  assert (get_string (_Structure_StaticMemberString2 (Obj.magic C_void) ) = "static member string 2");
  ignore (_Structure_StaticMemberString2 (Obj.magic ( s)));
  assert (_Structure_StaticMemberString2 (Obj.magic C_void) = s);
  assert (get_string (_Structure_ConstStaticMemberString (Obj.magic C_void) ) = "const static member string");

  assert (get_string (_stdstring_empty (Obj.magic C_void) ) = "");
  assert (get_string (_c_empty (Obj.magic C_void) ) = "");
  (* FIXME: Can't work out what C++ NULL maps to here...
  assert (_c_null '() = None)
  assert (_get_null (_c_null '()) = None)
  *)
  assert (get_string (_get_null (_c_empty (Obj.magic C_void)) ) = "non-null");
  assert (get_string (_get_null (_stdstring_empty (Obj.magic C_void)) ) = "non-null")
;;
