# Converted from soundemittersystem/soundemittersystem.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(soundemittersystem OUTPUT WIN bin/${SE_PLATSUBDIR}/soundemittersystem.dll LINUX bin/soundemittersystem64.so MAC bin/soundemittersystem.dylib)

target_sources(soundemittersystem PRIVATE
  ${SE_ROOT_DIR}/game/shared/interval.cpp
  ${SE_ROOT_DIR}/public/SoundParametersInternal.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  soundemittersystembase.cpp
  ${SE_ROOT_DIR}/game/shared/interval.h
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/Color.h
  ${SE_ROOT_DIR}/public/engine/IEngineSound.h
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/irecipientfilter.h
  ${SE_ROOT_DIR}/public/soundchars.h
  ${SE_ROOT_DIR}/public/SoundEmitterSystem/isoundemittersystembase.h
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
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/KeyValues.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/public/tier1/utldict.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlrbtree.h
  ${SE_ROOT_DIR}/public/tier1/utlsymbol.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/vstdlib/IKeyValuesSystem.h
  ${SE_ROOT_DIR}/public/vstdlib/random.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
  cbase.h
  soundemittersystembase.h
)

if (SE_OS_WIN)
  target_sources(soundemittersystem PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_compile_definitions(soundemittersystem PRIVATE
  SOUNDEMITTERSYSTEM_EXPORTS
  PROTECTED_THINGS_ENABLE
)
target_include_directories(soundemittersystem PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SE_ROOT_DIR}/game/shared
)
target_link_libraries(soundemittersystem PRIVATE
  tier1
)

if (NOT SE_OS_LINUX)
  target_link_libraries(soundemittersystem PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(soundemittersystem PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(soundemittersystem PRIVATE
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(soundemittersystem PRIVATE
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
  target_link_libraries(soundemittersystem PRIVATE
    breakpad
    coroutine_osx
    iconv
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(soundemittersystem PRIVATE
    fopen=dont_use_fopen
  )
endif()
