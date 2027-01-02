open Swig
open Director_pass_by_value

let passByVal = ref [| |]

let director_pass_by_value_Derived ob meth args =
  match meth with
    | "virtualMethod" -> passByVal := Array.append !passByVal [|args|]; C_void
    | _ -> (invoke ob) meth args

let d =
  new_derived_object
    new_DirectorPassByValueAbstractBase
    (director_pass_by_value_Derived) (Obj.magic C_void)

let cpp11 = get_bool (_has_cplusplus11 (Obj.magic C_void) )

let _ =
  let caller = new_Caller (Obj.magic C_void) in
  assert (( invoke ( caller ) ) "call_virtualMethod" (Obj.magic ( d)) = C_void);
  assert (Array.length !passByVal = 1);
(* TODO: only run if cpp11... let _ = _Counter_check_counts (C_list [C_int 0; C_int 0; C_int 0; C_int 1; C_int 0; C_int 1]) in*) (* check move constructor called and just one destructor *)
  let a = List.hd (fnhelper (!passByVal.(0))) in
  assert (get_int (( invoke ( a ) ) "getVal" (Obj.magic C_void) ) = 0x12345678);
  assert (( invoke ( a ) ) "~" (Obj.magic C_void) = C_void);
;;
