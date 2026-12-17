# Converted from tier3/tier3.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(tier3 )

target_sources(tier3 PRIVATE
  ${SE_ROOT_DIR}/public/bone_setup.cpp
  ${SE_ROOT_DIR}/public/collisionutils.cpp
  ${SE_ROOT_DIR}/public/studio.cpp
  choreoutils.cpp
  mdlutils.cpp
  scenetokenprocessor.cpp
  studiohdrstub.cpp
  tier3.cpp
  ${SE_ROOT_DIR}/public/tier3/choreoutils.h
  ${SE_ROOT_DIR}/public/tier3/mdlutils.h
  ${SE_ROOT_DIR}/public/tier3/scenetokenprocessor.h
  ${SE_ROOT_DIR}/public/tier3/tier3.h
)

if (SE_OS_WIN)
  target_sources(tier3 PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

if (SE_OS_MACOS)
  target_compile_options(tier3 PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()
