# Converted from serverbrowser/ServerBrowser.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(serverbrowser OUTPUT WIN bin/${SE_PLATSUBDIR}/serverbrowser.dll LINUX bin/serverbrowser64.so MAC bin/serverbrowser.dylib)

target_sources(serverbrowser PRIVATE
  ${SE_ROOT_DIR}/common/ServerBrowser/blacklisted_server_manager.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  BaseGamesPage.cpp
  BlacklistedServers.cpp
  CustomGames.cpp
  DialogAddServer.cpp
  DialogGameInfo.cpp
  DialogServerPassword.cpp
  FavoriteGames.cpp
  FriendsGames.cpp
  HistoryGames.cpp
  InternetGames.cpp
  LanGames.cpp
  ModList.cpp
  QuickListPanel.cpp
  ServerBrowser.cpp
  ServerBrowserDialog.cpp
  ServerContextMenu.cpp
  ServerListCompare.cpp
  SpectateGames.cpp
  VACBannedConnRefusedDialog.cpp
  ${SE_ROOT_DIR}/common/ServerBrowser/blacklisted_server_manager.h
  ${SE_ROOT_DIR}/common/ServerBrowser/IServerBrowser.h
  BaseGamesPage.h
  BlacklistedServers.h
  CustomGames.h
  DialogAddServer.h
  DialogGameInfo.h
  DialogServerPassword.h
  FavoriteGames.h
  FriendsGames.h
  HistoryGames.h
  InternetGames.h
  LanGames.h
  ModList.h
  QuickListPanel.h
  ServerBrowser.h
  ServerBrowserDialog.h
  ServerContextMenu.h
  ServerListCompare.h
  SpectateGames.h
  VACBannedConnRefusedDialog.h
)

if (SE_OS_WIN)
  target_sources(serverbrowser PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  )
endif()

target_link_libraries(serverbrowser PRIVATE
  mathlib
  tier1
  tier2
  tier3
  vgui_controls
)

if (NOT SE_OS_LINUX)
  target_link_libraries(serverbrowser PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(serverbrowser PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(serverbrowser PRIVATE
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(serverbrowser PRIVATE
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
  target_link_libraries(serverbrowser PRIVATE
    breakpad
    coroutine_osx
    iconv
  )
endif()

if (SE_OS_POSIX)
  target_compile_definitions(serverbrowser PRIVATE
    _USE_32BIT_TIME_T
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(serverbrowser PRIVATE
    VERSION_SAFE_STEAM_API_INTERFACES
    SERVERBROWSER_EXPORTS
    GAME_SRC
  )
  target_link_libraries(serverbrowser PRIVATE
    Advapi32
    Shell32
    User32
    Wsock32
    Ws2_32
  )
endif()
