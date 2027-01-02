(* This example was mostly lifted from the guile example directory *)

open Swig
open Example

let v = new_StringVector (Obj.magic C_void)

let _ =
  for i = 0 to (Array.length Sys.argv) - 1 do
    let str = C_string ((Sys.argv.(i)) ) in ignore(( invoke ( v ) ) "push_back" (Obj.magic ( str)))
  done

let _ = _vec_write (Obj.magic ( v))
