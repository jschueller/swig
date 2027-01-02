open Swig
open Extend_special_variables

let f = new_ForExtensionNewName (Obj.magic C_void)
let s = get_string (( invoke ( f ) ) "extended_renamed" (Obj.magic C_void) )
let s2 = get_string (( invoke ( f ) ) "extended_renamed" (Obj.magic ( C_int 10)) )

let _ =
  assert (s = "name:extended symname:extended_renamed wrapname: overname:__SWIG_0"
    ^ " decl:ForExtension::extended() fulldecl:char const *ForExtension::extended()"
    ^ " parentclasssymname:ForExtensionNewName parentclassname:ForExtension");
  assert (s2 = "name:extended symname:extended_renamed wrapname: overname:__SWIG_1"
    ^ " decl:ForExtension::extended(int) fulldecl:char const *ForExtension::extended(int)"
    ^ " parentclasssymname:ForExtensionNewName parentclassname:ForExtension")
;;

let e = new_ExtendTemplateInt (Obj.magic C_void)
let _ = ( invoke ( e ) ) "extending" (Obj.magic C_void)
