# Converted from utils/localization_check/localization_check.vpc (VPC). Platforms: win.

se_add_executable(localization_check CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/localization_check.exe)

target_sources(localization_check PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/game/shared/interval.cpp
  ${SE_ROOT_DIR}/public/filesystem_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/sentence.cpp
  ${SE_ROOT_DIR}/public/soundcombiner.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/UnicodeFileHelpers.cpp
  ${SE_ROOT_DIR}/utils/common/cmdlib.cpp
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.cpp
  ${SE_ROOT_DIR}/utils/common/pacifier.cpp
  ${SE_ROOT_DIR}/utils/common/scriplib.cpp
  ${SE_ROOT_DIR}/utils/hlfaceposer/snd_audio_source.cpp
  ${SE_ROOT_DIR}/utils/hlfaceposer/snd_wave_mixer.cpp
  ${SE_ROOT_DIR}/utils/hlfaceposer/snd_wave_mixer_adpcm.cpp
  ${SE_ROOT_DIR}/utils/hlfaceposer/snd_wave_source.cpp
  faceposersound_simple.cpp
  localization_check.cpp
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
  ${SE_ROOT_DIR}/public/isoundcombiner.h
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
  ${SE_ROOT_DIR}/public/UnicodeFileHelpers.h
  ${SE_ROOT_DIR}/public/vstdlib/IKeyValuesSystem.h
  ${SE_ROOT_DIR}/public/vstdlib/random.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
  ${SE_ROOT_DIR}/utils/common/cmdlib.h
  ${SE_ROOT_DIR}/utils/common/filesystem_tools.h
  ${SE_ROOT_DIR}/utils/common/pacifier.h
  ${SE_ROOT_DIR}/utils/common/scriplib.h
  ${SE_ROOT_DIR}/utils/hlfaceposer/snd_audio_source.h
  ${SE_ROOT_DIR}/utils/hlfaceposer/snd_wave_mixer.h
  ${SE_ROOT_DIR}/utils/hlfaceposer/snd_wave_mixer_adpcm.h
  ${SE_ROOT_DIR}/utils/hlfaceposer/snd_wave_mixer_private.h
  ${SE_ROOT_DIR}/utils/hlfaceposer/snd_wave_source.h
  cbase.h
)

target_compile_definitions(localization_check PRIVATE
  EXENAME=localization_check
)
target_include_directories(localization_check PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SE_ROOT_DIR}/game/shared
  ${SE_ROOT_DIR}/utils/hlfaceposer
)
target_link_libraries(localization_check PRIVATE
  WinMM
  odbc32
  odbccp32
  appframework
  choreoobjects
  mathlib
  tier0
  tier1
  tier2
  tier3
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(localization_check PRIVATE /NXCOMPAT)
endif()
