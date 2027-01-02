open Swig
open String_simple

let str = "olé"

let copy = get_string (_copy_str (C_string str) )

let _ = if str <> copy then
  raise (Failure ("Error: copy is not equal: original="^str^", copy="^copy))
