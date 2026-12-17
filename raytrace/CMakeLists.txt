# Converted from raytrace/raytrace.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(raytrace )

target_sources(raytrace PRIVATE
  raytrace.cpp
  trace2.cpp
  trace3.cpp
)

if (SE_OS_WIN)
  target_sources(raytrace PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

target_include_directories(raytrace PRIVATE
  ${SE_ROOT_DIR}/utils/common
)

if (SE_OS_MACOS)
  target_compile_options(raytrace PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()
