open Swig
open Overload_bool

let _ =
  assert (get_string (_overloaded (Obj.magic ( C_bool true)) ) = "bool");
  assert (get_string (_overloaded (Obj.magic ( C_bool false)) ) = "bool");
  assert (get_string (_overloaded (Obj.magic ( C_int 0)) ) = "int");
  assert (get_string (_overloaded (Obj.magic ( C_int 1)) ) = "int");
  assert (get_string (_overloaded (Obj.magic ( C_int 2)) ) = "int");
  assert (get_string (_overloaded (Obj.magic ( C_string "1234")) ) = "string");
  assert (get_string (_boolfunction (Obj.magic ( C_bool true)) ) = "true");
  assert (get_string (_boolfunction (Obj.magic ( C_bool false)) ) = "false");
  assert (get_string (_intfunction (Obj.magic ( C_bool true)) ) = "int");
  assert (get_string (_intfunction (Obj.magic ( C_bool false)) ) = "int");

  assert (get_string (_overloaded_ref (Obj.magic ( C_bool true)) ) = "bool");
  assert (get_string (_overloaded_ref (Obj.magic ( C_bool false)) ) = "bool");
  assert (get_string (_overloaded_ref (Obj.magic ( C_int 0)) ) = "int");
  assert (get_string (_overloaded_ref (Obj.magic ( C_int 1)) ) = "int");
  assert (get_string (_overloaded_ref (Obj.magic ( C_int 2)) ) = "int");
  assert (get_string (_overloaded_ref (Obj.magic ( C_string "1234")) ) = "string");
  assert (get_string (_boolfunction_ref (Obj.magic ( C_bool true)) ) = "true");
  assert (get_string (_boolfunction_ref (Obj.magic ( C_bool false)) ) = "false");
  assert (get_string (_intfunction_ref (Obj.magic ( C_bool true)) ) = "int");
  assert (get_string (_intfunction_ref (Obj.magic ( C_bool false)) ) = "int");
;;
