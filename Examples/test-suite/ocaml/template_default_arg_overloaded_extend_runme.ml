open Swig
open Template_default_arg_overloaded_extend

let _ =
  let rs = new_ResultSet (Obj.magic C_void) and sp = new_SearchPoint (Obj.magic C_void) in
  assert (get_int (( invoke ( rs ) ) "go_get_method" (Obj.magic ( C_list [ C_int 0 ; sp ])) ) = -1);
  assert (get_int (( invoke ( rs ) ) "go_get_method" (Obj.magic ( C_list [ C_int 0 ; sp ; C_int 100 ])) ) = 100);
  assert (get_int (( invoke ( rs ) ) "go_get_template" (Obj.magic ( C_list [ C_int 0 ; sp ])) ) = -2);
  assert (get_int (( invoke ( rs ) ) "go_get_template" (Obj.magic ( C_list [ C_int 0 ; sp ; C_int 100 ])) ) = 100);

  assert (get_string (( invoke ( rs ) ) "over" (Obj.magic C_void) ) = "over(int)");
  assert (get_string (( invoke ( rs ) ) "over" (Obj.magic ( C_int 10)) ) = "over(int)");
  assert (get_string (( invoke ( rs ) ) "over" (Obj.magic ( sp)) ) = "over(giai2::SearchPoint, int)");
  assert (get_string (( invoke ( rs ) ) "over" (Obj.magic ( C_list [ sp ; C_int 10 ])) ) = "over(giai2::SearchPoint, int)");
  assert (get_string (( invoke ( rs ) ) "over" (Obj.magic ( C_list [ C_bool true ; sp ])) ) = "over(bool, gaia2::SearchPoint, int)");
  assert (get_string (( invoke ( rs ) ) "over" (Obj.magic ( C_list [ C_bool true ; sp ; C_int 10 ])) ) = "over(bool, gaia2::SearchPoint, int)");
;;
