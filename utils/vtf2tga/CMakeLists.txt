# Converted from utils/vtf2tga/vtf2tga.vpc (VPC). Platforms: win, linux.

se_add_executable(vtf2tga CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vtf2tga.exe LINUX vtf2tga)

target_sources(vtf2tga PRIVATE
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  vtf2tga.cpp
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/string_t.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/fasttimer.h
  ${SE_ROOT_DIR}/public/tier0/memdbgon.h
  ${SE_ROOT_DIR}/public/tier0/platform.h
  ${SE_ROOT_DIR}/public/tier0/protected_things.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
  ${SE_ROOT_DIR}/public/vtf/vtf.h
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
)

if (SE_OS_WIN)
  target_sources(vtf2tga PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  )
endif()

target_compile_definitions(vtf2tga PRIVATE
  EXENAME=vtf2tga
)
target_link_libraries(vtf2tga PRIVATE
  bitmap
  mathlib
  tier1
  tier2
  vtf
)

if (SE_OS_LINUX)
  target_link_libraries(vtf2tga PRIVATE
    thirdparty/gperftools-2.0/.libs
    -ltcmalloc_minimal
    lib/public/linux64
    -ltier064
    -lvstdlib64
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(vtf2tga PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_WIN)
  target_link_options(vtf2tga PRIVATE /NXCOMPAT)
endif()
