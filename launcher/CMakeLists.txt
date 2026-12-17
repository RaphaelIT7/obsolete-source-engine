# Converted from launcher/launcher.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(launcher OUTPUT WIN bin/${SE_PLATSUBDIR}/launcher.dll LINUX bin/launcher64.so MAC bin/launcher.dylib)

target_sources(launcher PRIVATE
  boot_app_system_group.cpp
  file_logger.cpp
  launcher_main.cpp
  resource_listing.cpp
  vcr_helpers.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/common/scoped_app_locale.h
  ${SE_ROOT_DIR}/common/windows/scoped_com_initializer.h
  ${SE_ROOT_DIR}/common/windows/scoped_timer_resolution.h
  ${SE_ROOT_DIR}/common/windows/scoped_winsock_initializer.h
  boot_app_system_group.h
  file_logger.h
  resource_listing.h
  scoped_app_multirun.h
  scoped_app_relaunch.h
  scoped_heap_leak_dumper.h
  vcr_helpers.h
)

if (SE_OS_WIN)
  target_sources(launcher PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_compile_definitions(launcher PRIVATE
  LAUNCHERONLY
)
target_include_directories(launcher PRIVATE
  ${SE_ROOT_DIR}/out/build
)
target_link_libraries(launcher PRIVATE
  appframework
  tier1
  tier2
  tier3
)

if (NOT SE_OS_LINUX)
  target_link_libraries(launcher PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(launcher PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(launcher PRIVATE
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
    -ltogl64
  )
  target_link_options(launcher PRIVATE
    -Wl,--enable-new-dtags
    -Wl,-z,origin
    -Wl,-rpath,'$$ORIGIN'
  )
endif()

if (SE_OS_MACOS)
  target_link_libraries(launcher PRIVATE
    togl
    breakpad
    coroutine_osx
    "-framework Carbon"
    "-framework AppKit"
    "-framework OpenGL"
    "-framework IOKit"
    iconv
  )
endif()

if (SE_OS_POSIX)
  target_link_libraries(launcher PRIVATE
    ${SE_ROOT_DIR}/thirdparty/SDL/out/SDL3.a
  )
endif()

if (SE_OS_WIN)
  target_include_directories(launcher PRIVATE
    ${SE_ROOT_DIR}/thirdparty/SDL
    ${SE_ROOT_DIR}/thirdparty/SDL/include
  )
  target_link_libraries(launcher PRIVATE
    Advapi32
    Shell32
    Shlwapi
    WinMM
    Ws2_32
    ${SE_ROOT_DIR}/thirdparty/SDL/out/SDL3.lib
  )
endif()


if (SE_OS_WIN)
  se_copy_after_build(launcher DESTINATION ${SE_GAME_DIR}/bin/${SE_PLATSUBDIR} FILES ${SE_ROOT_DIR}/thirdparty/SDL/out/SDL3.dll)
endif()
