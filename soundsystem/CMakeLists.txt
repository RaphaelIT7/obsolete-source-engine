# Converted from soundsystem/soundsystem.vpc (VPC). Platforms: win.

se_add_shared_library(soundsystem OUTPUT WIN bin/${SE_PLATSUBDIR}/soundsystem.dll)

target_sources(soundsystem PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/sentence.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  snd_audio_source.cpp
  snd_dev_wave.cpp
  snd_wave_mixer.cpp
  snd_wave_mixer_adpcm.cpp
  snd_wave_source.cpp
  soundsystem.cpp
  ${SE_ROOT_DIR}/public/soundsystem/isoundsystem.h
  ${SE_ROOT_DIR}/public/soundsystem/snd_audio_source.h
  ${SE_ROOT_DIR}/public/soundsystem/snd_device.h
  snd_dev_wave.h
  snd_wave_mixer.h
  snd_wave_mixer_adpcm.h
  snd_wave_mixer_private.h
  snd_wave_source.h
  soundsystem.h
)

target_compile_definitions(soundsystem PRIVATE
  SOUNDSYSTEM_EXPORTS
)
target_link_libraries(soundsystem PRIVATE
  WinMM
  User32
  mathlib
  ${SE_ROOT_DIR}/thirdparty/mss/bin/win64/mss64.lib
  tier0
  tier1
  tier2
  vstdlib
)


if (SE_OS_WIN)
  se_copy_after_build(soundsystem DESTINATION ${SE_GAME_DIR}/bin/${SE_PLATSUBDIR} FILES ${SE_ROOT_DIR}/thirdparty/mss/bin/win64/mss64.dll)
endif()
