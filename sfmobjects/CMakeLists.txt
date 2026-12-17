# Converted from sfmobjects/sfmobjects.vpc (VPC). Platforms: win.

se_add_static_library(sfmobjects )

target_sources(sfmobjects PRIVATE
  ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  exportfacialanimation.cpp
  flexcontrolbuilder.cpp
  sfmanimationsetutils.cpp
  sfmphonemeextractor.cpp
  sfmsession.cpp
  ${SE_ROOT_DIR}/public/sfmobjects/exportfacialanimation.h
  ${SE_ROOT_DIR}/public/sfmobjects/flexcontrolbuilder.h
  ${SE_ROOT_DIR}/public/sfmobjects/sfmanimationsetutils.h
  ${SE_ROOT_DIR}/public/sfmobjects/sfmphonemeextractor.h
  ${SE_ROOT_DIR}/public/sfmobjects/sfmsession.h
)

target_compile_definitions(sfmobjects PRIVATE
  SFMOBJECTS_LIB
)
