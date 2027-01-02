open Swig
open Throw_exception

let x = new_Foo (Obj.magic C_void)

let check meth args expected =
  try
    let _ = ((invoke x) meth (args)) in assert false
  with Failure msg -> assert (msg = expected)

let _ =
  check "test_int" (Obj.magic C_void) "C++ int exception thrown, value: 37";
  check "test_msg" (Obj.magic C_void) "Dead";
  check "test_cls" (Obj.magic C_void) "C++ CError exception thrown";
  check "test_cls_ptr" (Obj.magic C_void) "C++ CError * exception thrown";
  check "test_cls_ref" (Obj.magic C_void) "C++ CError & exception thrown";
  check "test_cls_td" (Obj.magic C_void) "C++ Namespace::ErrorTypedef exception thrown";
  check "test_cls_ptr_td" (Obj.magic C_void) "C++ Namespace::ErrorPtr exception thrown";
  check "test_cls_ref_td" (Obj.magic C_void) "C++ Namespace::ErrorRef exception thrown";
  check "test_array" (Obj.magic C_void) "C++ int [10] exception thrown";
  check "test_enum" (Obj.magic C_void) "C++ Namespace::EnumTest exception thrown";
  check "test_multi" (Obj.magic ( C_int 1)) "C++ int exception thrown, value: 37";
  check "test_multi" (Obj.magic ( C_int 2)) "Dead";
  check "test_multi" (Obj.magic ( C_int 3)) "C++ CError exception thrown";
;;
