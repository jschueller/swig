open Swig
open Char_binary

let _ =
  let t = new_Test (Obj.magic C_void) in
  assert (get_int (( invoke ( t ) ) "strlen" (Obj.magic ( C_string "hile")) ) = 4);
  assert (get_int (( invoke ( t ) ) "ustrlen" (Obj.magic ( C_string "hile")) ) = 4);
  assert (get_int (( invoke ( t ) ) "strlen" (Obj.magic ( C_string "hil\x00")) ) = 4);
  assert (get_int (( invoke ( t ) ) "ustrlen" (Obj.magic ( C_string "hil\x00")) ) = 4);

  let pc = _new_pchar (Obj.magic ( C_int 5)) in
  assert (_pchar_setitem (Obj.magic ( C_list [ pc ; C_int 0 ; C_char 'h' ])) = C_void);
  assert (_pchar_setitem (Obj.magic ( C_list [ pc ; C_int 1 ; C_char 'o' ])) = C_void);
  assert (_pchar_setitem (Obj.magic ( C_list [ pc ; C_int 2 ; C_char 'l' ])) = C_void);
  assert (_pchar_setitem (Obj.magic ( C_list [ pc ; C_int 3 ; C_char 'a' ])) = C_void);
  assert (_pchar_setitem (Obj.magic ( C_list [ pc ; C_int 4 ; C_int 0 ])) = C_void);
  assert (get_int (( invoke ( t ) ) "strlen" (Obj.magic ( pc)) ) = 4);
  assert (get_int (( invoke ( t ) ) "ustrlen" (Obj.magic ( pc)) ) = 4);
  ignore (_var_pchar (Obj.magic ( pc)));
  assert (get_string (_var_pchar (Obj.magic C_void) ) = "hola");
  ignore (_var_namet (Obj.magic ( pc)));
  assert (get_string (_var_namet (Obj.magic C_void) ) = "hola");
  _delete_pchar(pc)
;;
