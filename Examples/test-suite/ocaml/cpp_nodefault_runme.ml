open Swig
open Cpp_nodefault

let foo1 = new_Foo (Obj.magic ( C_list [ C_int 1 ; C_int 2 ]))
let _ = ( invoke ( foo1 ) ) "[a]" (Obj.magic ( C_int 5))
let _ = assert ((get_int (( invoke ( foo1 ) ) "[a]" (Obj.magic C_void) )) = 5)

let foo2 = _create (Obj.magic ( C_list [ C_int 1 ; C_int 2 ]))
let _ = _consume (Obj.magic ( C_list [ foo1 ; foo2 ]))

let bar1 = new_Bar (Obj.magic C_void)
let gvar = _gvar (Obj.magic C_void)
let args = (C_list [ gvar ; foo2 ])
let _ = ( invoke ( bar1 ) ) "consume" (Obj.magic ( args))
let foo3 = ( invoke ( bar1 ) ) "create" (Obj.magic ( C_list [ C_int 1 ; C_int 2 ]))
let _ = ( invoke ( foo3 ) ) "[a]" (Obj.magic ( C_int 6))
let _ = assert ((get_int (( invoke ( foo3 ) ) "[a]" (Obj.magic C_void) )) = 6)
