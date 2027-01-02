open Swig
open Constover

let test_str = C_string ("test" )
let _ =
  assert ((get_string (_test (test_str) )) = "test");
  assert ((get_string (_test_pconst (test_str) )) = "test_pconst");
;;

let f = new_Foo (Obj.magic C_void)
let _ =
  assert ((get_string (( invoke ( f ) ) "test" (Obj.magic ( test_str)) )) = "test");
  assert ((get_string (( invoke ( f ) ) "test_pconst" (Obj.magic ( test_str)) )) = "test_pconst");
  assert ((get_string (( invoke ( f ) ) "test_constm" (Obj.magic ( test_str)) )) = "test_constmethod");
  assert ((get_string (( invoke ( f ) ) "test_pconstm" (Obj.magic ( test_str)) )) = "test_pconstmethod");
;;
