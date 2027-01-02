open Swig
open Li_std_except

let _ =
  let t = new_Test (Obj.magic C_void) in
  try let _ = ( invoke ( t ) ) "throw_bad_cast" (Obj.magic C_void) in assert false with Failure s -> ();
  try let _ = ( invoke ( t ) ) "throw_bad_exception" (Obj.magic C_void) in assert false with Failure s -> ();
  try let _ = ( invoke ( t ) ) "throw_domain_error" (Obj.magic C_void) in assert false with Failure s -> assert (s = "oops");
  try let _ = ( invoke ( t ) ) "throw_exception" (Obj.magic C_void) in assert false with Failure s -> ();
  try let _ = ( invoke ( t ) ) "throw_invalid_argument" (Obj.magic C_void) in assert false with Invalid_argument s -> assert (s = "oops");
  try let _ = ( invoke ( t ) ) "throw_length_error" (Obj.magic C_void) in assert false with Failure s -> assert (s = "oops");
  try let _ = ( invoke ( t ) ) "throw_logic_error" (Obj.magic C_void) in assert false with Failure s -> assert (s = "oops");
  try let _ = ( invoke ( t ) ) "throw_out_of_range" (Obj.magic C_void) in assert false with Failure s -> assert (s = "oops");
  try let _ = ( invoke ( t ) ) "throw_overflow_error" (Obj.magic C_void) in assert false with Failure s -> assert (s = "oops");
  try let _ = ( invoke ( t ) ) "throw_range_error" (Obj.magic C_void) in assert false with Failure s -> assert (s = "oops");
  try let _ = ( invoke ( t ) ) "throw_runtime_error" (Obj.magic C_void) in assert false with Failure s -> assert (s = "oops");
  try let _ = ( invoke ( t ) ) "throw_underflow_error" (Obj.magic C_void) in assert false with Failure s -> assert (s = "oops");
;;
