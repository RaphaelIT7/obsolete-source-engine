# Converted from utils/vpk/vpk.vpc (VPC). Platforms: win, linux.

se_add_executable(vpk CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vpk.exe LINUX bin/vpk_linux64)

target_sources(vpk PRIVATE
  ${SE_ROOT_DIR}/common/crypto.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  packtest.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
)

if (SE_OS_WIN)
  target_sources(vpk PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  )
endif()

target_link_libraries(vpk PRIVATE
  bitmap
  mathlib
  tier1
  tier2
  vpklib
)

if (SE_OS_LINUX)
  target_compile_definitions(vpk PRIVATE
    EXENAME=bin\vpk_linux64
  )
  target_include_directories(vpk PRIVATE
    ${SE_ROOT_DIR}/utils/common
  )
  target_link_libraries(vpk PRIVATE
    ${SE_ROOT_DIR}/thirdparty/linux64/libcryptopp.a
    thirdparty/gperftools-2.0/.libs
    -ltcmalloc_minimal
    lib/public/linux64
    -ltier064
    -lvstdlib64
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(vpk PRIVATE
    EXENAME=vpk
  )
  target_link_libraries(vpk PRIVATE
    tier0
    vstdlib
  )
  target_link_libraries(vpk PRIVATE
    $<$<CONFIG:Debug>:${SE_ROOT_DIR}/thirdparty/cryptopp/x64/Output/Debug/cryptlib.lib>
  )
  target_link_libraries(vpk PRIVATE
    $<$<NOT:$<CONFIG:Debug>>:${SE_ROOT_DIR}/thirdparty/cryptopp/x64/Output/Release/cryptlib.lib>
  )
endif()

if (SE_OS_WIN)
  target_link_options(vpk PRIVATE /NXCOMPAT)
endif()
