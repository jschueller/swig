open Swig
open Varargs_overload

let _ =
  assert (get_string (_vararg_over1 (Obj.magic ( C_string "Hello")) ) = "Hello");
  assert (get_string (_vararg_over1 (Obj.magic ( C_int 2)) ) = "2");
  assert (get_string (_vararg_over2 (Obj.magic ( C_string "Hello")) ) = "Hello");
  assert (get_string (_vararg_over2 (Obj.magic ( C_list [ C_int 2 ; C_double 2.2 ])) ) = "2 2.2");

  assert (get_string (_vararg_over3 (Obj.magic ( C_string "Hello")) ) = "Hello");
  assert (get_string (_vararg_over3 (Obj.magic ( C_list [ C_int 2 ; C_double 2.2 ; C_string "hey" ])) ) = "2 2.2 hey");
  assert (get_string (_vararg_over4 (Obj.magic ( C_string "Hello")) ) = "Hello");
  assert (get_string (_vararg_over4 (Obj.magic ( C_int 123)) ) = "123");
  assert (get_string (_vararg_over4 (Obj.magic ( C_list [ C_string "Hello" ; C_int 123 ])) ) = "Hello");


  (* Same as above but non-vararg function declared first *)

  assert (get_string (_vararg_over6 (Obj.magic ( C_string "Hello")) ) = "Hello");
  assert (get_string (_vararg_over6 (Obj.magic ( C_int 2)) ) = "2");
  assert (get_string (_vararg_over7 (Obj.magic ( C_string "Hello")) ) = "Hello");
  assert (get_string (_vararg_over7 (Obj.magic ( C_list [ C_int 2 ; C_double 2.2 ])) ) = "2 2.2");

  assert (get_string (_vararg_over8 (Obj.magic ( C_string "Hello")) ) = "Hello");
  assert (get_string (_vararg_over8 (Obj.magic ( C_list [ C_int 2 ; C_double 2.2 ; C_string "hey" ])) ) = "2 2.2 hey");
  assert (get_string (_vararg_over9 (Obj.magic ( C_string "Hello")) ) = "Hello");
  assert (get_string (_vararg_over9 (Obj.magic ( C_int 123)) ) = "123");
  assert (get_string (_vararg_over9 (Obj.magic ( C_list [ C_string "Hello" ; C_int 123 ])) ) = "Hello");
;;
