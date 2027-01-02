open Swig
open Director_member_pointer

let member_ptr_director ob meth args =
  match meth with
    | "useMemberPtr" ->
      (match args with
         | C_list [ m; x ] -> _MemberPtrDirector_callMemberPtr (C_list [ m; C_int ((get_int x) + 10) ])
         | _ -> raise (Failure meth))
    | "useMemberPtrCref" ->
      (match args with
         | C_list [ m; x ] -> _MemberPtrDirector_callMemberPtr (C_list [ m; C_int ((get_int x) + 20) ])
         | _ -> raise (Failure meth))
    | "getMemberPtr" -> _MemberPtrDirector_addPtr (Obj.magic C_void)
    | "getMemberPtrCref" -> _MemberPtrDirector_addPtr (Obj.magic C_void)
    | _ -> (invoke ob) meth args

let _ =
  let d = new_MemberPtrDirector (Obj.magic C_void) in
  assert (get_int (( invoke ( d ) ) "callUseMemberPtr" (Obj.magic ( (C_int 5))) ) = 7);
  assert (get_int (( invoke ( d ) ) "callUseMemberPtrCref" (Obj.magic ( (C_int 5))) ) = 7);
  assert (get_int (( invoke ( d ) ) "callGetMemberPtr" (Obj.magic ( (C_int 5))) ) = 6);
  assert (get_int (( invoke ( d ) ) "callGetMemberPtrCref" (Obj.magic ( (C_int 5))) ) = 6);
  let d = new_derived_object new_MemberPtrDirector (member_ptr_director) (Obj.magic C_void) in
  assert (get_int (( invoke ( d ) ) "callUseMemberPtr" (Obj.magic ( (C_int 5))) ) = 17);
  assert (get_int (( invoke ( d ) ) "callUseMemberPtrCref" (Obj.magic ( (C_int 5))) ) = 27);
  assert (get_int (( invoke ( d ) ) "callGetMemberPtr" (Obj.magic ( (C_int 5))) ) = 7);
  assert (get_int (( invoke ( d ) ) "callGetMemberPtrCref" (Obj.magic ( (C_int 5))) ) = 7)
