# Converted from vpklib/vpklib.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(vpklib )

target_sources(vpklib PRIVATE
  ${SE_ROOT_DIR}/common/simplebitstring.cpp
  packedstore.cpp
  ${SE_ROOT_DIR}/common/crypto.h
  ${SE_ROOT_DIR}/common/simplebitstring.h
  ${SE_ROOT_DIR}/public/vpklib/packedstore.h
  packedstore_internal.h
)

if (SE_OS_WIN)
  target_sources(vpklib PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

target_include_directories(vpklib PRIVATE
  ${SE_ROOT_DIR}/external
  ${SE_ROOT_DIR}/thirdparty/cryptopp
)

if (SE_OS_MACOS)
  target_compile_options(vpklib PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()
