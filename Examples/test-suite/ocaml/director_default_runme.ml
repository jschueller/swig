open Swig
open Director_default

let director_default_MyFoo ob meth args =
  match meth with
      "Msg" -> (match args with
                  | C_list [ msg ] -> C_string ("director_default_MyFoo-" ^ (get_string (msg )))
                  | _ -> raise (Failure "director_default_MyFoo::Msg()"))
    | _ -> (invoke ob) meth args

let _ =
  let a = new_derived_object new_Foo (director_default_MyFoo) (Obj.magic ( C_int 10)) in
  assert (get_string (( invoke ( a ) ) "GetMsg" (Obj.magic C_void) ) = "director_default_MyFoo-default");
  assert (get_string (( invoke ( a ) ) "GetMsg" (Obj.magic ( C_string "boo")) ) = "director_default_MyFoo-boo");
  let f = new_Foo (Obj.magic ( C_int 10)) in
  assert (get_string (( invoke ( f ) ) "GetMsg" (Obj.magic C_void) ) = "Foo-default");
  assert (get_string (( invoke ( f ) ) "GetMsg" (Obj.magic ( C_string "boo")) ) = "Foo-boo");

  let b = new_Bar (Obj.magic ( C_int 1)) in
  assert (get_string (( invoke ( b ) ) "GetMsg" (Obj.magic C_void) ) = "Bar-default");
  assert (get_string (( invoke ( b ) ) "GetMsg" (Obj.magic ( C_string "boo")) ) = "Bar-boo");
  let b2 = new_Bar (Obj.magic C_void) in
  assert (get_string (( invoke ( b2 ) ) "GetMsg" (Obj.magic C_void) ) = "Bar-default");
  assert (get_string (( invoke ( b2 ) ) "GetMsg" (Obj.magic ( C_string "boo")) ) = "Bar-boo");
;;
