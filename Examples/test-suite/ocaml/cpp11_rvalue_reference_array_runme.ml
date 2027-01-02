open Swig
open Cpp11_rvalue_reference_array

let null_rejected f = try ignore (f ()); false with Invalid_argument _ -> true

let () =
  (* An rvalue reference to an array is passed as a reference to an array, which cannot be NULL *)
  assert (get_int (_sum_of (_others_address C_void) ) = 100);
  assert (get_int (_first_of (_others_unsized_address C_void) ) = 10);
  assert (get_int (_items_sum (_items_address C_void) ) = 3);
  assert (null_rejected (fun () -> _sum_of (C_list [ C_void ])));
  assert (null_rejected (fun () -> _first_of (C_list [ C_void ])));

  (* An rvalue reference to an array of char is a string *)
  assert (get_int (_length_of (C_string "abc") ) = 3);
  assert (get_int (_length_of_writable (C_string "xy") ) = 2);
  assert (null_rejected (fun () -> _length_of (C_list [ C_void ])));

  (* Setting a variable that is an rvalue reference to an array copies into the array it refers to *)
  assert (get_int (_numbers_sum C_void ) = 10);
  ignore (_numbers_rref (_others_address C_void));
  assert (get_int (_numbers_sum C_void ) = 100);
  assert (get_string (_letters_rref C_void ) = "abc");
  ignore (_letters_rref (C_string "xy"));
  assert (get_string (_letters_are C_void ) = "xy");

  let member = new_RvalueRefArrayMember (Obj.magic C_void) in
  assert (get_int ((invoke member) "sum" C_void ) = 10);
  ignore ((invoke member) "[member_rref]" (_others_address C_void));
  assert (get_int ((invoke member) "sum" C_void ) = 100);
  assert (get_string ((invoke member) "[text_rref]" C_void ) = "hi");
  ignore ((invoke member) "[text_rref]" (C_string "bye"));
  assert (get_string ((invoke member) "text_is" C_void ) = "bye")
