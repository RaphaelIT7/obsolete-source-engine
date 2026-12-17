# Converted from fgdlib/fgdlib.vpc (VPC). Platforms: win.

se_add_static_library(fgdlib )

target_sources(fgdlib PRIVATE
  ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  gamedata.cpp
  gdclass.cpp
  gdvar.cpp
  inputoutput.cpp
  wckeyvalues.cpp
  ${SE_ROOT_DIR}/public/fgdlib/fgdlib.h
  ${SE_ROOT_DIR}/public/fgdlib/gamedata.h
  ${SE_ROOT_DIR}/public/fgdlib/gdclass.h
  ${SE_ROOT_DIR}/public/fgdlib/gdvar.h
  ${SE_ROOT_DIR}/public/fgdlib/helperinfo.h
  ${SE_ROOT_DIR}/public/fgdlib/ieditortexture.h
  ${SE_ROOT_DIR}/public/fgdlib/inputoutput.h
  ${SE_ROOT_DIR}/public/fgdlib/wckeyvalues.h
)

target_include_directories(fgdlib PRIVATE
  ${SE_ROOT_DIR}/utils/common
)
