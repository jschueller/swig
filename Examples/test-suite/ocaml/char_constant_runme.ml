open Swig
open Char_constant

let _ =
  assert (get_char (_CHAR_CONSTANT (Obj.magic C_void) ) = 'x');
  assert (get_string (_STRING_CONSTANT (Obj.magic C_void) ) = "xyzzy");
  assert (get_char (_ESC_CONST (Obj.magic C_void) ) = '\x01');
  assert (get_char (_NULL_CONST (Obj.magic C_void) ) = '\x00');
  assert (get_char (_SPECIALCHARA (Obj.magic C_void) ) = 'A');
  assert (get_char (_SPECIALCHARB (Obj.magic C_void) ) = 'B');
  assert (get_char (_SPECIALCHARC (Obj.magic C_void) ) = 'C');
  assert (get_char (_SPECIALCHARD (Obj.magic C_void) ) = 'D');
  assert (get_char (_SPECIALCHARE (Obj.magic C_void) ) = 'E');
  assert (get_char (_ia (Obj.magic C_void) ) = 'a');
  assert (get_char (_ib (Obj.magic C_void) ) = 'b');
;;
