open Swig
open Exception_order

let a = new_A (Obj.magic C_void)

let check meth args expected =
  try
    ignore ((invoke a) meth (args)); assert false
  with Failure msg -> assert (msg = expected)

let _ =
  check "foo" (Obj.magic C_void) "C++ E1 exception thrown";
  check "bar" (Obj.magic C_void) "C++ E2 exception thrown";
  check "foobar" (Obj.magic C_void) "postcatch unknown";
  check "barfoo" (C_int 1) "C++ E1 exception thrown";
  check "barfoo" (C_int 2) "C++ E2 * exception thrown";
;;
