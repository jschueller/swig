open Swig
open Extend_placement

let _ =
  let f = new_Foo (Obj.magic C_void) in
  assert (get_int (( invoke ( f ) ) "spam" (Obj.magic C_void) ) = 1);
  assert (get_int (( invoke ( new_Foo (Obj.magic ( C_int 1)) ) ) "spam" (Obj.magic C_void) ) = 1);
  let f = new_Foo (Obj.magic ( C_list [ C_int 1 ; C_int 1 ])) in
  assert (get_int (( invoke ( f ) ) "spam" (Obj.magic C_void) ) = 1);
  assert (get_int (( invoke ( f ) ) "spam" (Obj.magic ( C_string "hello")) ) = 2);
  assert (get_int (( invoke ( f ) ) "spam" (Obj.magic ( C_int 1)) ) = 1);
  assert (get_int (( invoke ( f ) ) "spam" (Obj.magic ( C_list [ C_int 1 ; C_int 2 ])) ) = 3);
  assert (get_int (( invoke ( f ) ) "spam" (Obj.magic ( C_list [ C_int 2 ; C_int 4 ; C_int 6 ])) ) = 6);
  assert (get_int (( invoke ( f ) ) "spam" (Obj.magic ( f)) ) = 0);
  let arg = C_double 1. in
  assert (get_int (( invoke ( f ) ) "spam" (Obj.magic ( C_list [ f ; arg ])) ) = 0);

  assert (get_int (( invoke ( new_Bar (Obj.magic C_void) ) ) "spam" (Obj.magic C_void) ) = 1);
  let b = new_Bar (Obj.magic ( C_int 1)) in
  assert (get_int (( invoke ( b ) ) "spam" (Obj.magic C_void) ) = 1);
  assert (get_int (( invoke ( b ) ) "spam" (Obj.magic ( C_string "hello")) ) = 2);
  assert (get_int (( invoke ( b ) ) "spam" (Obj.magic ( C_int 1)) ) = 1);
  assert (get_int (( invoke ( b ) ) "spam" (Obj.magic ( C_list [ C_int 1 ; C_int 2 ])) ) = 3);
  assert (get_int (( invoke ( b ) ) "spam" (Obj.magic ( C_list [ C_int 2 ; C_int 4 ; C_int 6 ])) ) = 6);
  assert (get_int (( invoke ( b ) ) "spam" (Obj.magic ( b)) ) = 0);
  let arg = C_double 1. in
  assert (get_int (( invoke ( b ) ) "spam" (Obj.magic ( C_list [ b ; arg ])) ) = 0);

  assert (get_int (( invoke ( new_FooTi (Obj.magic C_void) ) ) "spam" (Obj.magic C_void) ) = 1);
  assert (get_int (( invoke ( new_FooTi (Obj.magic ( C_int 1)) ) ) "spam" (Obj.magic C_void) ) = 1);
  let f = new_FooTi (Obj.magic ( C_list [ C_int 1 ; C_int 1 ])) in
  assert (get_int (( invoke ( f ) ) "spam" (Obj.magic C_void) ) = 1);
  assert (get_int (( invoke ( f ) ) "spam" (Obj.magic ( C_string "hello")) ) = 2);
  assert (get_int (( invoke ( f ) ) "spam" (Obj.magic ( C_int 1)) ) = 1);
  assert (get_int (( invoke ( f ) ) "spam" (Obj.magic ( C_list [ C_int 1 ; C_int 2 ])) ) = 3);
  assert (get_int (( invoke ( f ) ) "spam" (Obj.magic ( C_list [ C_int 2 ; C_int 4 ; C_int 6 ])) ) = 6);
  let foo = new_Foo (Obj.magic C_void) in
  assert (get_int (( invoke ( f ) ) "spam" (Obj.magic ( foo)) ) = 0);
  let arg = C_double 1. in
  assert (get_int (( invoke ( f ) ) "spam" (Obj.magic ( C_list [ foo ; arg ])) ) = 0);

  assert (get_int (( invoke ( new_BarTi (Obj.magic C_void) ) ) "spam" (Obj.magic C_void) ) = 1);
  let b = new_BarTi (Obj.magic ( C_int 1)) in
  assert (get_int (( invoke ( b ) ) "spam" (Obj.magic C_void) ) = 1);
  assert (get_int (( invoke ( b ) ) "spam" (Obj.magic ( C_string "hello")) ) = 2);
  assert (get_int (( invoke ( b ) ) "spam" (Obj.magic ( C_int 1)) ) = 1);
  assert (get_int (( invoke ( b ) ) "spam" (Obj.magic ( C_list [ C_int 1 ; C_int 2 ])) ) = 3);
  assert (get_int (( invoke ( b ) ) "spam" (Obj.magic ( C_list [ C_int 2 ; C_int 4 ; C_int 6 ])) ) = 6);
  let bar = new_Bar (Obj.magic C_void) in
  assert (get_int (( invoke ( b ) ) "spam" (Obj.magic ( bar)) ) = 0);
  let arg = C_double 1. in
  assert (get_int (( invoke ( b ) ) "spam" (Obj.magic ( C_list [ bar ; arg ])) ) = 0);
;;
