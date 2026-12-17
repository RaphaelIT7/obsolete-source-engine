# Converted from utils/psdinfo/psdinfo.vpc (VPC). Platforms: win.

se_add_executable(psdinfo CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/psdinfo.exe)

target_sources(psdinfo PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  psdinfo.cpp
)

target_compile_definitions(psdinfo PRIVATE
  EXENAME=psdinfo
)
target_include_directories(psdinfo PRIVATE
  vc/vcpackages
  "${SE_ROOT_DIR}/utils/Common Files/Microsoft Shared/MSEnv"
)
target_link_libraries(psdinfo PRIVATE
  bitmap
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(psdinfo PRIVATE /NXCOMPAT)
endif()
