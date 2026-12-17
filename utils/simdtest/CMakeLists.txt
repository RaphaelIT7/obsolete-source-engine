# Converted from utils/simdtest/simdtest.vpc (VPC). Platforms: win, linux.

se_add_executable(simdtest CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/simdtest.exe LINUX simdtest)

target_sources(simdtest PRIVATE
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  simdtest.cpp
)

if (SE_OS_WIN)
  target_sources(simdtest PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  )
endif()

target_compile_definitions(simdtest PRIVATE
  EXENAME=simdtest
)
target_link_libraries(simdtest PRIVATE
  mathlib
  tier1
  tier2
)

if (SE_OS_LINUX)
  target_include_directories(simdtest PRIVATE
    ${SE_ROOT_DIR}/utils/common
  )
  target_link_libraries(simdtest PRIVATE
    thirdparty/gperftools-2.0/.libs
    -ltcmalloc_minimal
    lib/public/linux64
    -ltier064
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(simdtest PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_WIN)
  target_link_options(simdtest PRIVATE /NXCOMPAT)
endif()
