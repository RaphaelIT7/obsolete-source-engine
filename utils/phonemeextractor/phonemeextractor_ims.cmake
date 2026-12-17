# Converted from utils/phonemeextractor/phonemeextractor_ims.vpc (VPC). Platforms: win.

se_add_shared_library(phonemeextractor_ims OUTPUT WIN bin/phonemeextractors/${SE_PLATSUBDIR}/phonemeextractor_ims.dll)

target_sources(phonemeextractor_ims PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/phonemeconverter.cpp
  ${SE_ROOT_DIR}/public/sentence.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  extractor_utils.cpp
  phonemeextractor_ims.cpp
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/phonemeconverter.h
  ${SE_ROOT_DIR}/public/phonemeextractor/phonemeextractor.h
  ${SE_ROOT_DIR}/public/sentence.h
  ${SE_ROOT_DIR}/public/string_t.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/fasttimer.h
  ${SE_ROOT_DIR}/public/tier0/platform.h
  ${SE_ROOT_DIR}/public/tier0/protected_things.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utllinkedlist.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
  talkback.h
)

target_compile_definitions(phonemeextractor_ims PRIVATE
  PHONEMEEXTRACTOR_EXPORTS
)
target_include_directories(phonemeextractor_ims PRIVATE
  ${SE_ROOT_DIR}/utils/common
  ${SE_ROOT_DIR}/utils/hlfaceposer
)
target_link_libraries(phonemeextractor_ims PRIVATE
  odbc32
  odbccp32
  mathlib
  tier0
  tier1
  vstdlib
)


if (SE_OS_WIN)
  file(GLOB lipsinc_data ${CMAKE_CURRENT_SOURCE_DIR}/lipsinc_data/*.dat)
  se_copy_after_build(phonemeextractor_ims
    DESTINATION ${SE_GAME_DIR}/bin/phonemeextractors/${SE_PLATSUBDIR}/lipsinc_data
    FILES ${lipsinc_data})
endif()
