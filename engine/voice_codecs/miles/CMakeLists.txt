# Converted from engine/voice_codecs/miles/vaudio_miles.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(vaudio_miles OUTPUT WIN bin/${SE_PLATSUBDIR}/vaudio_miles.dll LINUX bin/vaudio_miles64.so MAC bin/vaudio_miles.dylib)

target_sources(vaudio_miles PRIVATE
  ${SE_ROOT_DIR}/engine/voice_codecs/frame_encoder/voice_codec_frame.cpp
  milesbase.cpp
  mp3_miles.cpp
  voice_codec_miles.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  milesbase.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/vaudio/ivaudio.h
  ${SE_ROOT_DIR}/thirdparty/minimp3/minimp3_ex.h
  ${SE_ROOT_DIR}/thirdparty/mss/include/mss.h
)

if (SE_OS_WIN)
  target_sources(vaudio_miles PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_include_directories(vaudio_miles PRIVATE
  ${SE_ROOT_DIR}/engine/voice_codecs/frame_encoder
  ${SE_ROOT_DIR}/engine/audio/public
  ${SE_ROOT_DIR}/engine
)
target_link_libraries(vaudio_miles PRIVATE
  tier1
)

if (NOT SE_OS_LINUX)
  target_link_libraries(vaudio_miles PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(vaudio_miles PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(vaudio_miles PRIVATE
    ${SE_ROOT_DIR}/engine/voice_codecs/lib/public/linux64
    -ltier064
    -lvstdlib64
    -lMiles
    openal
  )
  target_link_options(vaudio_miles PRIVATE
    -Wl,--wrap=freopen
    -Wl,--wrap=fopen
    -Wl,--wrap=fopen64
    -Wl,--wrap=open
    -Wl,--wrap=open64
    -Wl,--wrap=creat
    -Wl,--wrap=access
    -Wl,--wrap=stat
    -Wl,--wrap=lstat
    -Wl,--wrap=scandir
    -Wl,--wrap=opendir
    -Wl,--wrap=__xstat
    -Wl,--wrap=__lxstat
    -Wl,--wrap=__xstat64
    -Wl,--wrap=__lxstat64
    -Wl,--wrap=chmod
    -Wl,--wrap=chown
    -Wl,--wrap=lchown
    -Wl,--wrap=symlink
    -Wl,--wrap=link
    -Wl,--wrap=mknod
    -Wl,--wrap=mount
    -Wl,--wrap=unlink
    -Wl,--wrap=mkfifo
    -Wl,--wrap=rename
    -Wl,--wrap=utime
    -Wl,--wrap=utimes
    -Wl,--wrap=realpath
    -Wl,--wrap=mkdir
    -Wl,--wrap=rmdir
  )
endif()

if (SE_OS_MACOS)
  target_link_libraries(vaudio_miles PRIVATE
    ${SE_ROOT_DIR}/thirdparty/mss/bin/osx64/libMilesX64.dylib
    breakpad
    coroutine_osx
    iconv
  )
endif()

if (SE_OS_POSIX)
  target_include_directories(vaudio_miles PRIVATE
    ${SE_ROOT_DIR}/thirdparty
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(vaudio_miles PRIVATE
    ${SE_ROOT_DIR}/thirdparty/mss/bin/win64/mss64.lib
  )
endif()


if (SE_OS_WIN)
  se_copy_after_build(vaudio_miles DESTINATION ${SE_GAME_DIR}/bin/${SE_PLATSUBDIR} FILES ${SE_ROOT_DIR}/thirdparty/mss/bin/win64/mss64.dll)
endif()
