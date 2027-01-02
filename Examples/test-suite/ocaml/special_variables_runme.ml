open Swig
open Special_variables

let _ =
  assert (get_string (_ExceptionVars (Obj.magic ( C_list [ C_double 1.0 ; C_double 2.0 ])) ) =
    "result = Space::exceptionvars(arg1,arg2);  Space::exceptionvars  ExceptionVars   _wrap_ExceptionVarsspecial_variables  ");
  assert (get_string (_overloadedmethod (Obj.magic C_void) ) =
    "result = Space::overloadedmethod();  Space::overloadedmethod  overloadedmethod  __SWIG_1 _wrap_overloadedmethod__SWIG_1special_variables  ");
  assert (get_string (_overloadedmethod (Obj.magic ( C_double 10.0)) ) =
    "result = Space::overloadedmethod(arg1);  Space::overloadedmethod  overloadedmethod  __SWIG_0 _wrap_overloadedmethod__SWIG_0special_variables  ");

  let _ = new_ABC (Obj.magic ( C_list [ C_int 0 ; C_double 0.0 ])) in
  assert (get_string (_declaration (Obj.magic C_void) ) = "SpaceNamespace::ABC::ABC(int,double) SpaceNamespace::ABC::ABC(int,double)");
  let a = new_ABC (Obj.magic C_void) in
  assert (get_string (_declaration (Obj.magic C_void) ) = "SpaceNamespace::ABC::ABC() SpaceNamespace::ABC::ABC()");
  ignore (( invoke ( a ) ) "instancemethod" (Obj.magic ( C_int 1)));
  assert (get_string (_declaration (Obj.magic C_void) ) = "short *SpaceNamespace::ABC::instancemethod(int) SpaceNamespace::ABC::instancemethod(int)");
  ignore (( invoke ( a ) ) "instancemethod" (Obj.magic ( C_list [ C_int 1 ; C_bool false ])));
  assert (get_string (_declaration (Obj.magic C_void) ) = "short *SpaceNamespace::ABC::instancemethod(int,bool) SpaceNamespace::ABC::instancemethod(int,bool)");
  ignore (( invoke ( a ) ) "constmethod" (Obj.magic ( C_int 1)));
  assert (get_string (_declaration (Obj.magic C_void) ) = "short *SpaceNamespace::ABC::constmethod(int) const SpaceNamespace::ABC::constmethod(int) const");
  ignore (_ABC_staticmethod (Obj.magic ( C_list [ C_int 0 ; C_bool false ])));
  assert (get_string (_declaration (Obj.magic C_void) ) = "short *SpaceNamespace::ABC::staticmethod(int,bool) SpaceNamespace::ABC::staticmethod(int,bool)");
  ignore (_ABC_funcptrmethod (Obj.magic ( C_int 0)));
  assert (get_string (_declaration (Obj.magic C_void) ) = "int (*SpaceNamespace::ABC::funcptrmethod(int))(int,int) SpaceNamespace::ABC::funcptrmethod(int)");
  ignore (( invoke ( a ) ) "toInt" (Obj.magic C_void));
  assert (get_string (_declaration (Obj.magic C_void) ) = "SpaceNamespace::ABC::operator int() const SpaceNamespace::ABC::operator int() const");
  let funcptr = ( invoke ( a ) ) "[funcptrvar]" (Obj.magic C_void) in
  assert (get_string (_declaration (Obj.magic C_void) ) = "int (*SpaceNamespace::ABC::funcptrvar)(int) SpaceNamespace::ABC::funcptrvar");
  ignore (( invoke ( a ) ) "[funcptrvar]" (Obj.magic ( funcptr)));
  assert (get_string (_declaration (Obj.magic C_void) ) = "int (*SpaceNamespace::ABC::funcptrvar)(int) SpaceNamespace::ABC::funcptrvar");
  ignore (( invoke ( a ) ) "[stringvar]" (Obj.magic ( C_string "abc")));
  assert (get_string (_declaration (Obj.magic C_void) ) = "std::string SpaceNamespace::ABC::stringvar SpaceNamespace::ABC::stringvar");
  ignore (( invoke ( a ) ) "[stringvar]" (Obj.magic C_void));
  assert (get_string (_declaration (Obj.magic C_void) ) = "std::string SpaceNamespace::ABC::stringvar SpaceNamespace::ABC::stringvar");
  let funcptr = _globalfuncptrvar (Obj.magic C_void) in
  assert (get_string (_declaration (Obj.magic C_void) ) = "int (*SpaceNamespace::globalfuncptrvar)(int) SpaceNamespace::globalfuncptrvar");
  ignore (_globalfuncptrvar (Obj.magic ( funcptr)));
  assert (get_string (_declaration (Obj.magic C_void) ) = "int (*SpaceNamespace::globalfuncptrvar)(int) SpaceNamespace::globalfuncptrvar");
  let holder = new_UnnamedEnumHolder (Obj.magic C_void) in
  let e = ( invoke ( holder ) ) "[unnamedenumvar]" (Obj.magic C_void) in
  assert (get_string (_declaration (Obj.magic C_void) ) = "enum SpaceNamespace::UnnamedEnumHolder::unnamedenumvar SpaceNamespace::UnnamedEnumHolder::unnamedenumvar");
  ignore (( invoke ( holder ) ) "[unnamedenumvar]" (Obj.magic ( e)));
  assert (get_string (_declaration (Obj.magic C_void) ) = "enum SpaceNamespace::UnnamedEnumHolder::unnamedenumvar SpaceNamespace::UnnamedEnumHolder::unnamedenumvar");
  ignore (( invoke ( a ) ) "~" (Obj.magic C_void));
  assert (get_string (_declaration (Obj.magic C_void) ) = "SpaceNamespace::ABC::~ABC() SpaceNamespace::ABC::~ABC()");
  let abc = new_TemplateABC (Obj.magic C_void) in
  assert (get_string (_declaration (Obj.magic C_void) ) = "SpaceNamespace::Template< SpaceNamespace::ABC >::Template() SpaceNamespace::Template< SpaceNamespace::ABC >::Template()");
  let arg = new_ABC (Obj.magic C_void) in
  ignore (( invoke ( abc ) ) "tmethod" (Obj.magic ( arg)));
  assert (get_string (_declaration (Obj.magic C_void) ) = "std::string SpaceNamespace::Template< SpaceNamespace::ABC >::tmethod(SpaceNamespace::ABC) SpaceNamespace::Template< SpaceNamespace::ABC >::tmethod(SpaceNamespace::ABC)");
  ignore (( invoke ( abc ) ) "~" (Obj.magic C_void));
  assert (get_string (_declaration (Obj.magic C_void) ) = "SpaceNamespace::Template< SpaceNamespace::ABC >::~Template() SpaceNamespace::Template< SpaceNamespace::ABC >::~Template()");
  let arg = new_TemplateABC (Obj.magic C_void) in
  ignore (_globtemplate (arg));
  assert (get_string (_declaration (Obj.magic C_void) ) = "void SpaceNamespace::globtemplate(SpaceNamespace::Template< SpaceNamespace::ABC >) SpaceNamespace::globtemplate(SpaceNamespace::Template< SpaceNamespace::ABC >)");
  let es = new_ExceptionSpec (Obj.magic C_void) in
  assert (get_string (_declaration (Obj.magic C_void) ) =
    "SpaceNamespace::ExceptionSpec::ExceptionSpec() noexcept(false) SpaceNamespace::ExceptionSpec::ExceptionSpec() noexcept(false)");
  ignore (( invoke ( es ) ) "constnoexceptmethod" (Obj.magic ( C_int 1)));
  assert (get_string (_declaration (Obj.magic C_void) ) =
    "short *SpaceNamespace::ExceptionSpec::constnoexceptmethod(int) const noexcept " ^
    "SpaceNamespace::ExceptionSpec::constnoexceptmethod(int) const noexcept");
  ignore (_ExceptionSpec_noexceptfuncptrmethod (Obj.magic ( C_int 0)));
  assert (get_string (_declaration (Obj.magic C_void) ) =
    "int (*SpaceNamespace::ExceptionSpec::noexceptfuncptrmethod(int) noexcept)(int,int) " ^
    "SpaceNamespace::ExceptionSpec::noexceptfuncptrmethod(int) noexcept");
  ignore (( invoke ( es ) ) "throwmethod" (Obj.magic ( C_int 0)));
  assert (get_string (_declaration (Obj.magic C_void) ) =
    "void SpaceNamespace::ExceptionSpec::throwmethod(int) throw(int) SpaceNamespace::ExceptionSpec::throwmethod(int) throw(int)");
  ignore (( invoke ( es ) ) "~" (Obj.magic C_void));
  assert (get_string (_declaration (Obj.magic C_void) ) =
    "SpaceNamespace::ExceptionSpec::~ExceptionSpec() noexcept SpaceNamespace::ExceptionSpec::~ExceptionSpec() noexcept");
  ignore (_typedeffunction (Obj.magic ( C_int 0)));
  assert (get_string (_declaration (Obj.magic C_void) ) = "short *SpaceNamespace::typedeffunction(int) SpaceNamespace::typedeffunction(int)");
  let tm = new_TypedefMethods (Obj.magic C_void) in
  ignore (( invoke ( tm ) ) "typedefmethod" (Obj.magic ( C_int 0)));
  assert (get_string (_declaration (Obj.magic C_void) ) =
    "short *SpaceNamespace::TypedefMethods::typedefmethod(int) const SpaceNamespace::TypedefMethods::typedefmethod(int) const");
;;
