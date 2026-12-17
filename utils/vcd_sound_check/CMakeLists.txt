# Converted from utils/vcd_sound_check/vcd_sound_check.vpc (VPC). Platforms: win.

se_add_executable(vcd_sound_check CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/vcd_sound_check.exe)

target_sources(vcd_sound_check PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/game/shared/interval.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/scriplib.cpp
  StdAfx.cpp
  vcd_sound_check.cpp
  ${SE_ROOT_DIR}/game/shared/choreoactor.h
  ${SE_ROOT_DIR}/game/shared/choreochannel.h
  ${SE_ROOT_DIR}/game/shared/choreoevent.h
  ${SE_ROOT_DIR}/game/shared/choreoscene.h
  ${SE_ROOT_DIR}/game/shared/expressionsample.h
  ${SE_ROOT_DIR}/game/shared/ichoreoeventcallback.h
  ${SE_ROOT_DIR}/game/shared/interval.h
  ${SE_ROOT_DIR}/game/shared/iscenetokenprocessor.h
  ${SE_ROOT_DIR}/game/shared/sharedInterface.h
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/Color.h
  ${SE_ROOT_DIR}/public/engine/IEngineSound.h
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/filesystem_helpers.h
  ${SE_ROOT_DIR}/public/interpolatortypes.h
  ${SE_ROOT_DIR}/public/irecipientfilter.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/networkvar.h
  ${SE_ROOT_DIR}/public/soundchars.h
  ${SE_ROOT_DIR}/public/soundflags.h
  ${SE_ROOT_DIR}/public/string_t.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/fasttimer.h
  ${SE_ROOT_DIR}/public/tier0/icommandline.h
  ${SE_ROOT_DIR}/public/tier0/mem.h
  ${SE_ROOT_DIR}/public/tier0/memdbgoff.h
  ${SE_ROOT_DIR}/public/tier0/memdbgon.h
  ${SE_ROOT_DIR}/public/tier0/platform.h
  ${SE_ROOT_DIR}/public/tier0/protected_things.h
  ${SE_ROOT_DIR}/public/tier1/convar.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/KeyValues.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utldict.h
  ${SE_ROOT_DIR}/public/tier1/utllinkedlist.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlrbtree.h
  ${SE_ROOT_DIR}/public/tier1/utlsymbol.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/vstdlib/IKeyValuesSystem.h
  ${SE_ROOT_DIR}/public/vstdlib/random.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
  ${SE_ROOT_DIR}/utils/common/cmdlib.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
  ${SE_ROOT_DIR}/utils/common/scriplib.h
  cbase.h
)

target_compile_definitions(vcd_sound_check PRIVATE
  EXENAME=vcd_sound_check
)
target_include_directories(vcd_sound_check PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SE_ROOT_DIR}/game/shared
)
target_link_libraries(vcd_sound_check PRIVATE
  choreoobjects
  mathlib
  tier0
  tier1
  tier2
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vcd_sound_check PRIVATE /NXCOMPAT)
endif()

se_target_precompile_header(vcd_sound_check cbase.h)
set_source_files_properties(
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/game/shared/interval.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/scriplib.cpp
  TARGET_DIRECTORY vcd_sound_check
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)
