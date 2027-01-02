open Swig
open Extend_template_method

let _ =
  let em = new_ExtendMe (Obj.magic C_void) in
  assert (get_float (( invoke ( em ) ) "do_stuff_double" (Obj.magic ( C_list [ C_int 1 ; C_double 1.1 ])) ) = 1.1);
  assert (get_string (( invoke ( em ) ) "do_stuff_string" (Obj.magic ( C_list [ C_int 1 ; C_string "hello there" ])) ) = "hello there");
  assert (get_float (( invoke ( em ) ) "do_overloaded_stuff" (Obj.magic ( C_double 1.1)) ) = 1.1);
  assert (get_string (( invoke ( em ) ) "do_overloaded_stuff" (Obj.magic ( C_string "hello there")) ) = "hello there");

  assert (get_int (_ExtendMe_static_method (Obj.magic ( C_int 123)) ) = 123);
  ignore (new_ExtendMe (Obj.magic ( C_int 123)));
  let em = new_TemplateExtend (Obj.magic C_void) in
  assert (get_float (( invoke ( em ) ) "do_template_stuff_double" (Obj.magic ( C_list [ C_int 1 ; C_double 1.1 ])) ) = 1.1);
  assert (get_string (( invoke ( em ) ) "do_template_stuff_string" (Obj.magic ( C_list [ C_int 1 ; C_string "hello there" ])) ) = "hello there");
  assert (get_float (( invoke ( em ) ) "do_template_overloaded_stuff" (Obj.magic ( C_double 1.1)) ) = 1.1);
  assert (get_string (( invoke ( em ) ) "do_template_overloaded_stuff" (Obj.magic ( C_string "hello there")) ) = "hello there");
  assert (get_int (_TemplateExtend_static_template_method (Obj.magic ( C_int 123)) ) = 123);
  ignore (new_TemplateExtend (Obj.magic ( C_int 123)))
;;
