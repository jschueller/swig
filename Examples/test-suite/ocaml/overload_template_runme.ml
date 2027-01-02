open Swig
open Overload_template

let _ =
  assert (get_int (_foo (Obj.magic C_void) ) = 3);
  assert (get_int (_maximum (Obj.magic ( C_list [ C_int 3 ; C_int 4 ])) ) = 4);
  assert (get_float (_maximum (Obj.magic ( C_list [ C_double 3.4 ; C_double 5.2 ])) ) > 5.);
  assert (get_int (_mix1 (Obj.magic ( C_string "hi")) ) = 101);
  assert (get_int (_mix1 (Obj.magic ( C_list [ C_double 1.0 ; C_double 1.0 ])) ) = 102);
  assert (get_int (_mix1 (Obj.magic ( C_double 1.0)) ) = 103);
  assert (get_int (_mix2 (Obj.magic ( C_string "hi")) ) = 101);
  assert (get_int (_mix2 (Obj.magic ( C_list [ C_double 1.0 ; C_double 1.0 ])) ) = 102);
  assert (get_int (_mix2 (Obj.magic ( C_double 1.0)) ) = 103);
  assert (get_int (_mix3 (Obj.magic ( C_string "hi")) ) = 101);
  assert (get_int (_mix3 (Obj.magic ( C_list [ C_double 1.0 ; C_double 1.0 ])) ) = 102);
  assert (get_int (_mix3 (Obj.magic ( C_double 1.0)) ) = 103);

  assert (get_int (_overtparams1 (Obj.magic ( C_int 100)) ) = 10);
  assert (get_int (_overtparams1 (Obj.magic ( C_list [ C_double 100.0 ; C_int 100 ])) ) = 20);
  assert (get_int (_overtparams2 (Obj.magic ( C_list [ C_double 100.0 ; C_int 100 ])) ) = 40);
  assert (get_int (_overloaded (Obj.magic C_void) ) = 60);
  assert (get_int (_overloaded (Obj.magic ( C_list [ C_double 100.0 ; C_int 100 ])) ) = 70);
  assert (get_int (_overloadedagain (Obj.magic ( C_string "hello")) ) = 80);
  assert (get_int (_overloadedagain (Obj.magic C_void) ) = 90);

  assert (get_int (_specialization (Obj.magic ( C_int 10)) ) = 202);
  assert (get_int (_specialization (Obj.magic ( C_double 10.0)) ) = 203);
  assert (get_int (_specialization (Obj.magic ( C_list [ C_int 10 ; C_int 10 ])) ) = 204);
  assert (get_int (_specialization (Obj.magic ( C_list [ C_double 10.0 ; C_double 10.0 ])) ) = 205);
  assert (get_int (_specialization (Obj.magic ( C_list [ C_string "hi" ; C_string "hi" ])) ) = 201);

  assert (_xyz (Obj.magic C_void) = C_void);
  assert (_xyz_int (Obj.magic C_void) = C_void);
  assert (_xyz_double (Obj.magic C_void) = C_void);

  assert (get_int (_overload (Obj.magic ( C_string "hi")) ) = 0);
  assert (get_int (_overload (Obj.magic ( C_int 1)) ) = 10);
  assert (get_int (_overload (Obj.magic ( C_list [ C_int 1 ; C_int 1 ])) ) = 20);
  assert (get_int (_overload (Obj.magic ( C_list [ C_int 1 ; C_string "hello" ])) ) = 30);
  let k = new_Klass (Obj.magic C_void) in
  assert (get_int (_overload (Obj.magic ( k)) ) = 10);
  assert (get_int (_overload (Obj.magic ( C_list [ k ; k ])) ) = 20);
  assert (get_int (_overload (Obj.magic ( C_list [ k ; C_string "hello" ])) ) = 30);
  assert (get_int (_overload (Obj.magic ( C_list [ C_double 10.0 ; C_string "hi" ])) ) = 40);
  assert (get_int (_overload (Obj.magic C_void) ) = 50);

  assert (get_int (_nsoverload (Obj.magic ( C_string "hi")) ) = 1000);
  assert (get_int (_nsoverload (Obj.magic ( C_int 1)) ) = 1010);
  assert (get_int (_nsoverload (Obj.magic ( C_list [ C_int 1 ; C_int 1 ])) ) = 1020);
  assert (get_int (_nsoverload (Obj.magic ( C_list [ C_int 1 ; C_string "hello" ])) ) = 1030);
  assert (get_int (_nsoverload (Obj.magic ( k)) ) = 1010);
  assert (get_int (_nsoverload (Obj.magic ( C_list [ k ; k ])) ) = 1020);
  assert (get_int (_nsoverload (Obj.magic ( C_list [ k ; C_string "hello" ])) ) = 1030);
  assert (get_int (_nsoverload (Obj.magic ( C_list [ C_double 10.0 ; C_string "hi" ])) ) = 1040);
  assert (get_int (_nsoverload (Obj.magic C_void) ) = 1050);

  assert (_A_foo (Obj.magic ( C_int 1)) = C_void);
  let b = new_B (Obj.magic C_void) in
  assert (( invoke ( b ) ) "foo" (Obj.magic ( C_int 1)) = C_void);
;;
