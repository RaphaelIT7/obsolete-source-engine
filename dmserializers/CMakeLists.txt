# Converted from dmserializers/dmserializers.vpc (VPC). Platforms: win.

se_add_static_library(dmserializers )

target_sources(dmserializers PRIVATE
  ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  dmebaseimporter.cpp
  dmserializers.cpp
  importactbusy.cpp
  importkeyvaluebase.cpp
  importsfmv1.cpp
  importsfmv2.cpp
  importsfmv3.cpp
  importsfmv4.cpp
  importsfmv5.cpp
  importsfmv6.cpp
  importsfmv7.cpp
  importsfmv8.cpp
  importsfmv9.cpp
  importvmf.cpp
  importvmt.cpp
  dmebaseimporter.h
  dmserializers.h
  importkeyvaluebase.h
  ${SE_ROOT_DIR}/public/dmserializers/idmserializers.h
)

target_compile_definitions(dmserializers PRIVATE
  DMSERIALIZERS_LIB
)
