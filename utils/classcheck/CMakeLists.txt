# Converted from utils/classcheck/classcheck.vpc (VPC). Platforms: win.

se_add_executable(classcheck CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/classcheck.exe)

target_sources(classcheck PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  class.cpp
  classcheck.cpp
  classcheck_util.cpp
  processmodule.cpp
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier1/utldict.h
  class.h
  classcheck_util.h
  codeprocessor.h
  icodeprocessor.h
)

target_compile_definitions(classcheck PRIVATE
  EXENAME=classcheck
)
target_link_libraries(classcheck PRIVATE
  tier0
  tier1
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(classcheck PRIVATE /NXCOMPAT)
endif()
