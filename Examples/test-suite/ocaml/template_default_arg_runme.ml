open Swig
open Template_default_arg

let _ =
  let helloInt = new_Hello_int (Obj.magic C_void) and enumArg = _hi (Obj.magic C_void) in
  assert (( invoke ( helloInt ) ) "foo" (Obj.magic ( enumArg)) = C_void);
  assert (( invoke ( helloInt ) ) "foo" (Obj.magic C_void) = C_void);

  let x = new_X_int (Obj.magic C_void) in
  assert (get_int (( invoke ( x ) ) "meth" (Obj.magic ( C_list [ C_double 20.0 ; C_int 200 ])) ) = 200);
  assert (get_int (( invoke ( x ) ) "meth" (Obj.magic ( C_int 20)) ) = 20);
  assert (get_int (( invoke ( x ) ) "meth" (Obj.magic C_void) ) = 0);

  let x = new_Y_unsigned (Obj.magic C_void) in
  let args = C_list [ C_double 20.0 ; C_uint 200l ] in
  assert (get_int (( invoke ( x ) ) "meth" (Obj.magic ( args)) ) = 200);
  let args = C_uint 20l in
  assert (get_int (( invoke ( x ) ) "meth" (Obj.magic ( args)) ) = 20);
  assert (get_int (( invoke ( x ) ) "meth" (Obj.magic C_void) ) = 0);

  let x = new_X_longlong (Obj.magic C_void) in
  assert (get_int (( invoke ( x ) ) "meth" (Obj.magic ( C_double 20.0)) ) = 0);
  let x = new_X_longlong (Obj.magic ( C_double 20.0)) in
  assert (get_int (( invoke ( x ) ) "meth" (Obj.magic ( C_double 20.0)) ) = 0);
  let args = C_list [ C_double 20.0 ; C_int64 200L ] in
  let x = new_X_longlong (Obj.magic ( args)) in
  assert (get_int (( invoke ( x ) ) "meth" (Obj.magic ( C_double 20.0)) ) = 0);

  let x = new_X_int (Obj.magic C_void) in
  assert (get_int (( invoke ( x ) ) "meth" (Obj.magic ( C_double 20.0)) ) = 0);
  let x = new_X_int (Obj.magic ( C_double 20.0)) in
  assert (get_int (( invoke ( x ) ) "meth" (Obj.magic ( C_double 20.0)) ) = 0);
  let x = new_X_int (Obj.magic ( C_list [ C_double 20.0 ; C_int 200 ])) in
  assert (get_int (( invoke ( x ) ) "meth" (Obj.magic ( C_double 20.0)) ) = 0);

  let arg = new_Foo_int (Obj.magic C_void) in
  assert (get_int (_ott (Obj.magic ( arg)) ) = 30);
  assert (get_int (_ott (Obj.magic C_void) ) = 10);
  assert (get_int (_ott (Obj.magic ( C_int 1)) ) = 10);
  assert (get_int (_ott (Obj.magic ( C_list [ C_int 1 ; C_int 1 ])) ) = 10);
  assert (get_int (_ott (Obj.magic ( C_string "hi")) ) = 20);
  assert (get_int (_ott (Obj.magic ( C_list [ C_string "hi" ; C_int 1 ])) ) = 20);
  assert (get_int (_ott (Obj.magic ( C_list [ C_string "hi" ; C_int 1 ; C_int 1 ])) ) = 20);

  let arg = new_Hello_int (Obj.magic C_void) in
  assert (get_int (_ottstring (Obj.magic ( C_list [ arg ; C_string "hi" ])) ) = 40);
  assert (get_int (_ottstring (Obj.magic ( arg)) ) = 40);
  assert (get_int (_ottint (Obj.magic ( C_list [ arg ; C_int 1 ])) ) = 50);
  assert (get_int (_ottint (Obj.magic ( arg)) ) = 50);
  assert (get_int (_ott (Obj.magic ( C_list [ arg ; C_double 1.0 ])) ) = 60);
  assert (get_int (_ott (Obj.magic ( arg)) ) = 60);
;;
