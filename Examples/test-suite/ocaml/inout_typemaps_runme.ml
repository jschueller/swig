open Swig
open Inout_typemaps

let _ =
  assert (get_float (_AddOne1 (Obj.magic ( C_double 1.)) ) = 2.);
  assert (_AddOne3 (Obj.magic ( C_list [ C_int 10 ; C_int 20 ; C_int 30 ])) = C_list [C_double 11.;C_double 21.;C_double 31.]);
  assert (get_float (_AddOne1r (Obj.magic ( C_double 20.)) ) = 21.);
;;
