# Converted from tier2/tier2.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(tier2 )

target_sources(tier2 PRIVATE
  ${SE_ROOT_DIR}/public/map_utils.cpp
  ${SE_ROOT_DIR}/public/materialsystem/MaterialSystemUtil.cpp
  beamsegdraw.cpp
  camerautils.cpp
  defaultfilesystem.cpp
  dmconnect.cpp
  fileutils.cpp
  keybindings.cpp
  keyvaluesmacros.cpp
  meshutils.cpp
  p4helpers.cpp
  renderutils.cpp
  riff.cpp
  soundutils.cpp
  tier2.cpp
  util_init.cpp
  utlstreambuffer.cpp
  vconfig.cpp
  ${SE_ROOT_DIR}/public/tier2/beamsegdraw.h
  ${SE_ROOT_DIR}/public/tier2/camerautils.h
  ${SE_ROOT_DIR}/public/tier2/fileutils.h
  ${SE_ROOT_DIR}/public/tier2/keybindings.h
  ${SE_ROOT_DIR}/public/tier2/keyvaluesmacros.h
  ${SE_ROOT_DIR}/public/tier2/meshutils.h
  ${SE_ROOT_DIR}/public/tier2/renderutils.h
  ${SE_ROOT_DIR}/public/tier2/riff.h
  ${SE_ROOT_DIR}/public/tier2/soundutils.h
  ${SE_ROOT_DIR}/public/tier2/tier2.h
  ${SE_ROOT_DIR}/public/tier2/utlstreambuffer.h
  ${SE_ROOT_DIR}/public/tier2/vconfig.h
)

if (SE_OS_WIN)
  target_sources(tier2 PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

target_include_directories(tier2 PRIVATE
  ${SE_ROOT_DIR}/public/tier2
)

if (SE_OS_MACOS)
  target_compile_options(tier2 PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()
