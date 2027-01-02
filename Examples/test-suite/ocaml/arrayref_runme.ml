open Swig
open Arrayref

(* OCaml has no typemap for assigning to an array variable of an arbitrary type, so setting
   numbers_ref is left out here for the same reason setting numbers itself would be. *)

let () =
  assert (get_int (_numbers_sum C_void ) = 10);

  (* An array of char is a string here, and so is a reference to one. *)
  assert (get_string (_letters C_void ) = "abc");
  assert (get_string (_letters_ref C_void ) = "abc");
  assert (get_string (_letters_ref (C_string "xy") ) = "xy");
  assert (get_string (_letters_are C_void ) = "xy");
  assert (get_string (_frozen_ref C_void ) = "xyz");
  assert (get_int (_length_of_writable (C_string "abc") ) = 3);
  assert (try ignore (_length_of_writable (C_list [ C_void ])); false with Invalid_argument _ -> true);
  assert (try ignore (_length_of_writable (C_string "abcdefgh")); false with Invalid_argument _ -> true)
