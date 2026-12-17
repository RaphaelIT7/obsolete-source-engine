# Converted from inputsystem/inputsystem.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(inputsystem OUTPUT WIN bin/${SE_PLATSUBDIR}/inputsystem.dll LINUX bin/inputsystem64.so MAC bin/inputsystem.dylib)

target_sources(inputsystem PRIVATE
  inputsystem.cpp
  joystick_sdl.cpp
  key_translation.cpp
  steamcontroller.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  inputsystem.h
  key_translation.h
  ${SE_ROOT_DIR}/public/inputsystem/AnalogCode.h
  ${SE_ROOT_DIR}/public/inputsystem/ButtonCode.h
  ${SE_ROOT_DIR}/public/inputsystem/iinputsystem.h
  ${SE_ROOT_DIR}/public/inputsystem/InputEnums.h
)

if (SE_OS_WIN)
  target_sources(inputsystem PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
    novint.cpp
  )
endif()

target_compile_definitions(inputsystem PRIVATE
  VERSION_SAFE_STEAM_API_INTERFACES
)
target_link_libraries(inputsystem PRIVATE
  tier1
  tier2
)

if (NOT SE_OS_LINUX)
  target_link_libraries(inputsystem PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(inputsystem PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(inputsystem PRIVATE
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(inputsystem PRIVATE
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
  target_link_libraries(inputsystem PRIVATE
    breakpad
    coroutine_osx
    "-framework IOKit"
    "-framework Carbon"
    "-framework ForceFeedback"
    iconv
  )
endif()

if (SE_OS_POSIX)
  target_link_libraries(inputsystem PRIVATE
    ${SE_ROOT_DIR}/thirdparty/SDL/out/SDL3.a
  )
endif()

if (SE_OS_WIN)
  target_include_directories(inputsystem PRIVATE
    ${SE_ROOT_DIR}/thirdparty/SDL
    ${SE_ROOT_DIR}/thirdparty/SDL/include
  )
  target_link_libraries(inputsystem PRIVATE
    User32
    ${SE_ROOT_DIR}/thirdparty/SDL/out/SDL3.lib
  )
endif()


if (SE_OS_WIN)
  se_copy_after_build(inputsystem DESTINATION ${SE_GAME_DIR}/bin/${SE_PLATSUBDIR} FILES ${SE_ROOT_DIR}/thirdparty/SDL/out/SDL3.dll)
endif()
