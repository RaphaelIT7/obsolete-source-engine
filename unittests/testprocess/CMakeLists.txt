# Converted from unittests/testprocess/testprocess.vpc (VPC). Platforms: win.

se_add_executable(testprocess CONSOLE OUTPUT WIN ${SE_ROOT_DIR}/unittests/testprocess/${SE_PLATSUBDIR}/testprocess.exe)

target_sources(testprocess PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  testprocess.cpp
)

target_compile_definitions(testprocess PRIVATE
  EXENAME=testprocess
)
target_link_libraries(testprocess PRIVATE
  tier0
  tier1
  tier2
  vstdlib
)
target_compile_definitions(testprocess PRIVATE
  $<$<CONFIG:Debug>:PROTECTED_THINGS_DISABLE>
)
target_link_libraries(testprocess PRIVATE
  $<$<CONFIG:Debug>:WinMM>
)

if (SE_OS_WIN)
  target_link_options(testprocess PRIVATE /NXCOMPAT)
endif()
