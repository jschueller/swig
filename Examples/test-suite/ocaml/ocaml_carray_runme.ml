open Swig
open Ocaml_carray

let new_item v =
  let item = new_CarrayItem (Obj.magic C_void) in
  ignore ((invoke item) "[value]" (C_int v));
  item

let _ =
  let ints = C_array (Array.init 8 (fun i -> C_int (i + 1))) in
  assert (get_int (_sum_ints ints ) = 36);
  let doubles = C_array [| C_double 0.5; C_double 1.5; C_double 2.5; C_double 3.5 |] in
  assert (get_float (_sum_doubles doubles ) = 8.);
  let schars = C_array [| C_int (-1); C_int 2; C_int (-3); C_int 4 |] in
  assert (get_int (_sum_schars schars ) = 2);
  let uchars = C_array [| C_int 200; C_int 50; C_int 1; C_int 4 |] in
  assert (get_int (_sum_uchars uchars ) = 255);
  assert (get_int (_sum_items (C_array [| new_item 3; new_item 4 |]) ) = 7);
  assert (get_int (_count_chars (C_string "ab") ) = 2);
  (* C_void is passed as NULL for an array parameter *)
  assert (get_int (_sum_ints (C_list [ C_void ]) ) = -1);
  assert (get_float (_sum_doubles (C_list [ C_void ]) ) = -1.);
  assert (get_int (_sum_items (C_list [ C_void ]) ) = -1);
  (* Setting an array member variable to C_void raises an error, as there is nothing to copy from *)
  let m = new_CarrayMember (Obj.magic C_void) in
  ignore ((invoke m) "[ints]" ints);
  assert (try ignore ((invoke m) "[ints]" (C_list [ C_void ])); false with Invalid_argument _ -> true);
  assert (get_int (_sum_ints ((invoke m) "[ints]" C_void) ) = 36)
;;

let _ =
  let ints = C_array [| C_int 5; C_int 7; C_int 9 |] in
  assert (get_int (_sum_ints_unknown_size (C_list [ ints; C_int 3 ]) ) = 21);
  let doubles = C_array [| C_double 0.25; C_double 0.5 |] in
  assert (get_float (_sum_doubles_unknown_size (C_list [ doubles; C_int 2 ]) ) = 0.75);
  let items = C_array [| new_item 1; new_item 2; new_item 3; new_item 4 |] in
  assert (get_int (_sum_items_unknown_size (C_list [ items; C_int 4 ]) ) = 10);
  let colors = C_array [| C_enum `CARRAY_RED; C_enum `CARRAY_BLUE; C_enum `CARRAY_BLUE |] in
  assert (get_int (_sum_colors_unknown_size (C_list [ colors; C_int 3 ]) ) = 9);
  assert (get_int (_sum_ints_unknown_size (C_list [ C_void; C_int 0 ]) ) = -1);
  assert (get_int (_sum_items_unknown_size (C_list [ C_void; C_int 0 ]) ) = -1);
  assert (get_int (_sum_colors_unknown_size (C_list [ C_void; C_int 0 ]) ) = -1)
;;

let _ =
  let colors = C_array [| C_enum `CARRAY_RED; C_enum `CARRAY_GREEN; C_enum `CARRAY_BLUE |] in
  assert (get_int (_sum_colors colors ) = 7);
  assert (get_int (_sum_colors (C_list [ C_void ]) ) = -1);
  (* An array shorter than a fixed size array is an error *)
  let too_short f = try ignore (f ()); false with Invalid_argument _ -> true in
  assert (too_short (fun () -> _sum_ints (C_array [| C_int 1; C_int 2 |])));
  assert (too_short (fun () -> _sum_doubles (C_array [| C_double 0.5 |])));
  assert (too_short (fun () -> _sum_items (C_array [| new_item 3 |])));
  assert (too_short (fun () -> _sum_colors (C_array [| C_enum `CARRAY_RED |])));
  let m = new_CarrayMember (Obj.magic C_void) in
  assert (too_short (fun () -> (invoke m) "[ints]" (C_array [| C_int 1 |])))
;;

let _ =
  (* The arrays of the user's 'in' typemaps are static, so freeing them would crash *)
  assert (get_int (_first_user_int (C_array [| C_int 1 |]) ) = 10);
  assert (get_int (_first_user_color (C_array [| C_enum `CARRAY_RED |]) ) = 2)
;;
