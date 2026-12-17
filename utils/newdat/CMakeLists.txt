# Converted from utils/newdat/newdat.vpc (VPC). Platforms: win.

se_add_executable(newdat CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/newdat.exe)

target_sources(newdat PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  newdat.cpp
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier1/checksum_md5.h
)

target_compile_definitions(newdat PRIVATE
  EXENAME=newdat
  PROTECTED_THINGS_DISABLE
)
target_link_libraries(newdat PRIVATE
  tier0
  tier1
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(newdat PRIVATE /NXCOMPAT)
endif()
