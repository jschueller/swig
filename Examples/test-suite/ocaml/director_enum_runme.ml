open Swig
open Director_enum

let director_enum_MyFoo ob meth args =
  match meth with
    | "say_hi" ->
      (match args with
         | C_list [ C_enum `hello ] -> C_enum `yo
         | C_list [ C_enum `yo ] -> C_enum `awright
         | _ -> raise (Failure meth))
    | "say_hi_ref" ->
      (match args with
         | C_list [ C_enum `hi ] -> C_enum `hello
         | _ -> raise (Failure meth))
    | "say_bye" ->
      (match args with
         | C_list [ C_enum `aufwiedersehen ] -> C_enum `adios
         | _ -> raise (Failure meth))
    | _ -> (invoke ob) meth args

let _ =
  let a = new_derived_object new_Foo (director_enum_MyFoo) (Obj.magic C_void) in
  assert (( invoke ( a ) ) "ping" (Obj.magic ( (C_enum `hello))) = C_enum `yo);
  assert (( invoke ( a ) ) "ping" (Obj.magic ( (C_enum `yo))) = C_enum `awright);
  assert (( invoke ( a ) ) "ping_ref" (Obj.magic ( (C_enum `hi))) = C_enum `hello);
  assert (( invoke ( a ) ) "ping_member_enum" (Obj.magic ( (C_enum `aufwiedersehen))) = C_enum `adios);
  assert (( invoke ( a ) ) "say_hello" (Obj.magic ( (C_enum `hi))) = C_enum `hello);
  let b = new_Foo (Obj.magic C_void) in
  assert (( invoke ( b ) ) "ping" (Obj.magic ( (C_enum `awright))) = C_enum `awright);
  assert (( invoke ( b ) ) "ping_ref" (Obj.magic ( (C_enum `yo))) = C_enum `yo);
  assert (( invoke ( b ) ) "say_hi_ref" (Obj.magic ( (C_enum `awright))) = C_enum `awright);
  assert (( invoke ( b ) ) "ping_member_enum" (Obj.magic ( (C_enum `adios))) = C_enum `adios);
;;
