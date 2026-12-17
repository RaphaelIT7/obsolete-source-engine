# Converted from utils/kvc/kvc.vpc (VPC). Platforms: win.

se_add_executable(kvc CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/kvc.exe)

target_sources(kvc PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/kevvaluescompiler.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/pacifier.cpp
  kvc.cpp
  kvc_paintkit.cpp
  ${SE_ROOT_DIR}/public/keyvaluescompiler.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
  ${SE_ROOT_DIR}/utils/common/pacifier.h
)

target_compile_definitions(kvc PRIVATE
  EXENAME=kvc
)
target_link_libraries(kvc PRIVATE
  appframework
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(kvc PRIVATE /NXCOMPAT)
endif()
