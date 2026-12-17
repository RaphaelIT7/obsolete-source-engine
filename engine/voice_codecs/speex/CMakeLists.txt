# Converted from engine/voice_codecs/speex/vaudio_speex.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(vaudio_speex OUTPUT WIN bin/${SE_PLATSUBDIR}/vaudio_speex.dll LINUX bin/vaudio_speex64.so MAC bin/vaudio_speex.dylib)

target_sources(vaudio_speex PRIVATE
  ${SE_ROOT_DIR}/engine/voice_codecs/frame_encoder/voice_codec_frame.cpp
  VoiceEncoder_Speex.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/tier1/interface.cpp
  VoiceEncoder_Speex.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/vaudio/ivaudio.h
)

if (SE_OS_WIN)
  target_sources(vaudio_speex PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_compile_definitions(vaudio_speex PRIVATE
  SPEEX_EXPORTS
)
target_include_directories(vaudio_speex PRIVATE
  ${SE_ROOT_DIR}/engine/voice_codecs/frame_encoder
  ${SE_ROOT_DIR}/engine/audio/public
  ${SE_ROOT_DIR}/thirdparty/speex/include
)
target_link_libraries(vaudio_speex PRIVATE
  tier1
)

if (NOT SE_OS_LINUX)
  target_link_libraries(vaudio_speex PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(vaudio_speex PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(vaudio_speex PRIVATE
    ${SE_ROOT_DIR}/lib/common/linux64/libspeex64.a
    ${SE_ROOT_DIR}/engine/voice_codecs/lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(vaudio_speex PRIVATE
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
  target_link_libraries(vaudio_speex PRIVATE
    ${SE_ROOT_DIR}/lib/common/osx64/libspeex.a
    breakpad
    coroutine_osx
    iconv
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(vaudio_speex PRIVATE
    thirdparty_speex
  )
endif()
