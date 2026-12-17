# Converted from unittests/rt_test/rt_test.vpc (VPC). Platforms: win.

se_add_executable(rt_test CONSOLE OUTPUT WIN ${SE_ROOT_DIR}/unittests/rt_test/${SE_PLATSUBDIR}/rt_test.exe)

target_sources(rt_test PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  rt_test.cpp
)

target_compile_definitions(rt_test PRIVATE
  EXENAME=rt_test
)
target_link_libraries(rt_test PRIVATE
  bitmap
  mathlib
  raytrace
  tier0
  tier1
  tier2
  vstdlib
)
target_compile_definitions(rt_test PRIVATE
  $<$<CONFIG:Debug>:PROTECTED_THINGS_DISABLE>
)
target_link_libraries(rt_test PRIVATE
  $<$<CONFIG:Debug>:WinMM>
)

if (SE_OS_WIN)
  target_link_options(rt_test PRIVATE /NXCOMPAT)
endif()
