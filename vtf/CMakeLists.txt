# Converted from vtf/vtf.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(vtf )

target_sources(vtf PRIVATE
  vtf.cpp
  ${SE_ROOT_DIR}/public/vtf/vtf.h
  cvtf.h
  s3tc_decode.h
)

if (SE_OS_WIN)
  target_sources(vtf PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
    s3tc_decode.cpp
  )
endif()

if (SE_OS_MACOS)
  target_compile_options(vtf PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(vtf PRIVATE
    fopen=dont_use_fopen
  )
endif()
