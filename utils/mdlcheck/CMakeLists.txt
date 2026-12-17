# Converted from utils/mdlcheck/mdlcheck.vpc (VPC). Platforms: win.

se_add_executable(mdlcheck CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/mdlcheck.exe)

target_sources(mdlcheck PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  mdlcheck.cpp
  mdlcheck_util.cpp
  stdafx.cpp
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/mathlib/vector4d.h
  ${SE_ROOT_DIR}/public/string_t.h
  ${SE_ROOT_DIR}/public/studio.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/fasttimer.h
  ${SE_ROOT_DIR}/public/tier0/memdbgon.h
  ${SE_ROOT_DIR}/public/tier0/platform.h
  ${SE_ROOT_DIR}/public/tier0/protected_things.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utldict.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlrbtree.h
  ${SE_ROOT_DIR}/public/tier1/utlsymbol.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
  mdlcheck_util.h
  stdafx.h
)

target_compile_definitions(mdlcheck PRIVATE
  EXENAME=mdlcheck
)
target_link_libraries(mdlcheck PRIVATE
  tier0
  tier1
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(mdlcheck PRIVATE /NXCOMPAT)
endif()
