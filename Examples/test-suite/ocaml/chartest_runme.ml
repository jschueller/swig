open Swig
open Chartest

let _ =
  assert (get_char (_GetPrintableChar (Obj.magic C_void) ) = 'a');
  assert (get_char (_GetUnprintableChar (Obj.magic C_void) ) = '\127');
  assert (get_char (_printable_global_char (Obj.magic C_void) ) = 'a');
  assert (get_char (_unprintable_global_char (Obj.magic C_void) ) = '\127');
  assert (get_char (_globchar0 (Obj.magic C_void) ) = '\x00');
  assert (get_char (_globchar1 (Obj.magic C_void) ) = '\x01');
  assert (get_char (_globchar2 (Obj.magic C_void) ) = '\n');
  assert (get_char (_globcharA (Obj.magic C_void) ) = 'A');
  assert (get_char (_globcharB (Obj.magic C_void) ) = 'B');
  assert (get_char (_globcharC (Obj.magic C_void) ) = 'C');
  assert (get_char (_globcharD (Obj.magic C_void) ) = 'D');
  assert (get_char (_globcharE (Obj.magic C_void) ) = 'E');
  assert (get_char (_CharTestClass_memberchar0 (Obj.magic C_void) ) = '\x00');
  assert (get_char (_CharTestClass_memberchar1 (Obj.magic C_void) ) = '\x01');
  assert (get_char (_CharTestClass_memberchar2 (Obj.magic C_void) ) = '\n');
  assert (get_char (_CharTestClass_membercharA (Obj.magic C_void) ) = 'A');
  assert (get_char (_CharTestClass_membercharB (Obj.magic C_void) ) = 'B');
  assert (get_char (_CharTestClass_membercharC (Obj.magic C_void) ) = 'C');
  assert (get_char (_CharTestClass_membercharD (Obj.magic C_void) ) = 'D');
  assert (get_char (_CharTestClass_membercharE (Obj.magic C_void) ) = 'E');
;;
