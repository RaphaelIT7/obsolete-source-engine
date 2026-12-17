# Converted from dedicated/dedicated.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(dedicated OUTPUT WIN bin/${SE_PLATSUBDIR}/dedicated.dll LINUX bin/libdedicated64.so MAC bin/libdedicated.dylib)

target_sources(dedicated PRIVATE
  ${SE_ROOT_DIR}/common/crypto.cpp
  ${SE_ROOT_DIR}/common/netapi.cpp
  console/conproc.cpp
  console/textconsole.cpp
  filesystem.cpp
  sys_common.cpp
  sys_ded.cpp
  ${SE_ROOT_DIR}/filesystem/basefilesystem.cpp
  ${SE_ROOT_DIR}/filesystem/filesystem_async.cpp
  ${SE_ROOT_DIR}/filesystem/filesystem_stdio.cpp
  ${SE_ROOT_DIR}/filesystem/filetracker.cpp
  ${SE_ROOT_DIR}/filesystem/packfile.cpp
  ${SE_ROOT_DIR}/filesystem/QueuedLoader.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/zip_utils.cpp
  ${SE_ROOT_DIR}/common/GameUI/ObjectList.h
  ${SE_ROOT_DIR}/common/IAdminServer.h
  ${SE_ROOT_DIR}/common/IManageServer.h
  ${SE_ROOT_DIR}/common/IObjectContainer.h
  ${SE_ROOT_DIR}/common/netapi.h
  args_win.h
  console/conproc.h
  console/textconsole.h
  console/TextConsoleWin32.h
  dedicated.h
  isystem.h
  vgui/CreateMultiplayerGameServerPage.h
  vgui/MainPanel.h
  vgui/vguihelpers.h
  ${SE_ROOT_DIR}/filesystem/filetracker.h
  ${SE_ROOT_DIR}/filesystem/threadsaferefcountedobject.h
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/engine_hlds_api.h
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/idedicatedexports.h
  ${SE_ROOT_DIR}/public/ifilelist.h
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  ${SE_ROOT_DIR}/public/mathlib/vector.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/string_t.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/fasttimer.h
  ${SE_ROOT_DIR}/public/tier0/icommandline.h
  ${SE_ROOT_DIR}/public/tier0/platform.h
  ${SE_ROOT_DIR}/public/tier0/protected_things.h
  ${SE_ROOT_DIR}/public/tier0/vcr_shared.h
  ${SE_ROOT_DIR}/public/tier0/vcrmode.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
)

if (SE_OS_POSIX)
  target_sources(dedicated PRIVATE
    console/TextConsoleUnix.cpp
    sys_linux.cpp
    ${SE_ROOT_DIR}/filesystem/linux_support.cpp
  )
endif()

if (SE_OS_WIN)
  target_sources(dedicated PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
    args_win.cpp
    console/TextConsoleWin32.cpp
    dedicated.rc
    sys_windows.cpp
    vgui/CreateMultiplayerGameServerPage.cpp
    vgui/MainPanel.cpp
    vgui/vguihelpers.cpp
    ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  )
endif()

target_compile_definitions(dedicated PRIVATE
  DEDICATED
  LAUNCHERONLY
  SUPPORT_PACKED_STORE
)
target_include_directories(dedicated PRIVATE
  ${SE_ROOT_DIR}/out/build
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SE_ROOT_DIR}/engine
)
target_link_libraries(dedicated PRIVATE
  appframework
  mathlib
  tier1
  tier2
  tier3
  vpklib
)

if (NOT SE_OS_LINUX)
  target_link_libraries(dedicated PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(dedicated PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(dedicated PRIVATE
    ${SE_ROOT_DIR}/thirdparty/linux64/libcryptopp.a
    ${SE_ROOT_DIR}/thirdparty/libedit-3.1/src/.libs/libedit.a
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(dedicated PRIVATE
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
  target_link_libraries(dedicated PRIVATE
    ${SE_ROOT_DIR}/thirdparty/libcryptopp.a
    breakpad
    coroutine_osx
    "-framework AppKit"
    iconv
    edit
    curses
  )
endif()

if (SE_OS_POSIX)
  target_include_directories(dedicated PRIVATE
    ${SE_ROOT_DIR}/thirdparty/SDL/include
  )
  target_link_libraries(dedicated PRIVATE
    ${SE_ROOT_DIR}/thirdparty/SDL/out/Release/SDL3.a
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(dedicated PRIVATE
    Shell32
    Ws2_32
    odbc32
    odbccp32
    WinMM
    User32
    vgui_controls
  )
  target_link_libraries(dedicated PRIVATE
    $<$<CONFIG:Debug>:${SE_ROOT_DIR}/thirdparty/cryptopp/x64/Output/Debug/cryptlib.lib>
  )
  target_link_libraries(dedicated PRIVATE
    $<$<NOT:$<CONFIG:Debug>>:${SE_ROOT_DIR}/thirdparty/cryptopp/x64/Output/Release/cryptlib.lib>
  )
endif()

if (SE_OS_WIN)
  target_link_options(dedicated PRIVATE /DELAYLOAD:User32.dll)
  target_link_libraries(dedicated PRIVATE delayimp)
endif()
