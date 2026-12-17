# Converted from gameui/GameUI.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(gameUI OUTPUT WIN bin/${SE_PLATSUBDIR}/gameUI.dll LINUX bin/gameUI64.so MAC bin/gameUI.dylib)

target_sources(gameUI PRIVATE
  ${SE_ROOT_DIR}/common/crypto.cpp
  ${SE_ROOT_DIR}/common/GameUI/cvarslider.cpp
  ${SE_ROOT_DIR}/common/GameUI/ObjectList.cpp
  ${SE_ROOT_DIR}/common/GameUI/scriptobject.cpp
  ${SE_ROOT_DIR}/common/imageutils.cpp
  ${SE_ROOT_DIR}/common/language.cpp
  BackgroundMenuButton.cpp
  BasePanel.cpp
  BaseSaveGameDialog.cpp
  BenchmarkDialog.cpp
  BitmapImagePanel.cpp
  BonusMapsDatabase.cpp
  BonusMapsDialog.cpp
  CommandCheckButton.cpp
  CommentaryDialog.cpp
  CommentaryExplanationDialog.cpp
  ContentControlDialog.cpp
  CreateMultiplayerGameBotPage.cpp
  CreateMultiplayerGameDialog.cpp
  CreateMultiplayerGameGameplayPage.cpp
  CreateMultiplayerGameServerPage.cpp
  CustomTabExplanationDialog.cpp
  CvarNegateCheckButton.cpp
  CvarTextEntry.cpp
  CvarToggleCheckButton.cpp
  GameConsole.cpp
  GameConsoleDialog.cpp
  GameUI_Interface.cpp
  gameui_util.cpp
  HapticControlBox.cpp
  KeyToggleCheckButton.cpp
  LabeledCommandComboBox.cpp
  LoadCommentaryDialog.cpp
  LoadGameDialog.cpp
  LoadingDialog.cpp
  matchmaking/achievementsdialog.cpp
  matchmaking/basedialog.cpp
  matchmaking/dialogmenu.cpp
  matchmaking/leaderboarddialog.cpp
  matchmaking/matchmakingbasepanel.cpp
  matchmaking/pausedialog.cpp
  matchmaking/sessionbrowserdialog.cpp
  matchmaking/sessionlobbydialog.cpp
  matchmaking/sessionoptionsdialog.cpp
  matchmaking/welcomedialog.cpp
  ModInfo.cpp
  MouseMessageForwardingPanel.cpp
  MultiplayerAdvancedDialog.cpp
  NewGameDialog.cpp
  OptionsDialog.cpp
  OptionsSubAudio.cpp
  OptionsSubDifficulty.cpp
  OptionsSubGame.cpp
  OptionsSubKeyboard.cpp
  OptionsSubMouse.cpp
  OptionsSubMultiplayer.cpp
  OptionsSubPortal.cpp
  OptionsSubVideo.cpp
  OptionsSubVoice.cpp
  PanelListPanel.cpp
  PlayerListDialog.cpp
  RunGameEngine.cpp
  SaveGameBrowserDialog.cpp
  SaveGameDialog.cpp
  Sys_Utils.cpp
  TextEntryBox.cpp
  TGAImagePanel.cpp
  URLButton.cpp
  vcontrolslistpanel.cpp
  VGuiSystemModuleLoader.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  ${SE_ROOT_DIR}/common/GameUI/cvarslider.h
  ${SE_ROOT_DIR}/common/GameUI/IGameUI.h
  ${SE_ROOT_DIR}/common/GameUI/ObjectList.h
  ${SE_ROOT_DIR}/common/GameUI/scriptobject.h
  ${SE_ROOT_DIR}/common/imageutils.h
  ${SE_ROOT_DIR}/common/IObjectContainer.h
  ${SE_ROOT_DIR}/common/IRunGameEngine.h
  ${SE_ROOT_DIR}/common/IVguiModule.h
  ${SE_ROOT_DIR}/common/IVGuiModuleLoader.h
  ${SE_ROOT_DIR}/common/language.h
  ${SE_ROOT_DIR}/common/ValveCDKeyGameAndTerritoryCodes.h
  BackgroundMenuButton.h
  BasePanel.h
  BaseSaveGameDialog.h
  BenchmarkDialog.h
  BitmapImagePanel.h
  BonusMapsDatabase.h
  BonusMapsDialog.h
  CDKeyEntryDialog.h
  ChangeGameDialog.h
  CommandCheckButton.h
  CommentaryDialog.h
  CommentaryExplanationDialog.h
  ContentControlDialog.h
  CreateMultiplayerGameBotPage.h
  CreateMultiplayerGameDialog.h
  CreateMultiplayerGameGameplayPage.h
  CreateMultiplayerGameServerPage.h
  CustomTabExplanationDialog.h
  CvarNegateCheckButton.h
  CvarTextEntry.h
  CvarToggleCheckButton.h
  EngineInterface.h
  GameConsole.h
  GameConsoleDialog.h
  GameUI_Interface.h
  gameui_util.h
  HapticControlBox.h
  KeyToggleCheckButton.h
  LabeledCommandComboBox.h
  LoadGameDialog.h
  LoadingDialog.h
  matchmaking/achievementsdialog.h
  matchmaking/basedialog.h
  matchmaking/dialogmenu.h
  matchmaking/leaderboarddialog.h
  matchmaking/matchmakingbasepanel.h
  matchmaking/pausedialog.h
  matchmaking/sessionbrowserdialog.h
  matchmaking/sessionlobbydialog.h
  matchmaking/sessionoptionsdialog.h
  matchmaking/welcomedialog.h
  ModInfo.h
  MouseMessageForwardingPanel.h
  MultiplayerAdvancedDialog.h
  NewGameDialog.h
  OptionsDialog.h
  OptionsSubAudio.h
  OptionsSubDifficulty.h
  OptionsSubGame.h
  OptionsSubHaptics.h
  OptionsSubKeyboard.h
  OptionsSubMouse.h
  OptionsSubMultiplayer.h
  OptionsSubPortal.h
  OptionsSubVideo.h
  OptionsSubVoice.h
  PanelListPanel.h
  PlayerListDialog.h
  SaveGameBrowserDialog.h
  SaveGameDialog.h
  Sys_Utils.h
  TextEntryBox.h
  TGAImagePanel.h
  URLButton.h
  vcontrolslistpanel.h
  VGuiSystemModuleLoader.h
  ${SE_ROOT_DIR}/public/game/client/IGameClientExports.h
  ${SE_ROOT_DIR}/public/iachievementmgr.h
  ${SE_ROOT_DIR}/public/IGameUIFuncs.h
  ${SE_ROOT_DIR}/public/savegame_version.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/tracker/common/TrackerMessageFlags.h
  ${SE_ROOT_DIR}/vgui2/src/Memorybitmap.h
)

if (SE_OS_WIN)
  target_sources(gameUI PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
    ${SE_ROOT_DIR}/common/netapi.cpp
    ChangeGameDialog.cpp
    LogoFile.cpp
    OptionsSubHaptics.cpp
    ${SE_ROOT_DIR}/tracker/common/msgbuffer.cpp
  )
endif()

target_compile_definitions(gameUI PRIVATE
  GAMEUI_EXPORTS
  VERSION_SAFE_STEAM_API_INTERFACES
)
target_include_directories(gameUI PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SE_ROOT_DIR}/vgui2/include
  ${SE_ROOT_DIR}/vgui2/controls
  ${SE_ROOT_DIR}/common/GameUI
  ${SE_ROOT_DIR}/thirdparty/libjpeg-turbo
  ${SE_ROOT_DIR}/thirdparty/libjpeg-turbo/out
  ${SE_ROOT_DIR}/thirdparty/libjpeg-turbo/out/Release
  ${SE_ROOT_DIR}/thirdparty/libpng
  ${SE_ROOT_DIR}/thirdparty/libpng/out
  ${SE_ROOT_DIR}/thirdparty/libpng/out/Release
  ${SE_ROOT_DIR}/thirdparty/zlib
  ${SE_ROOT_DIR}/thirdparty/zlib/out
  ${SE_ROOT_DIR}/thirdparty/zlib/out/Release
)
target_link_libraries(gameUI PRIVATE
  bitmap
  mathlib
  matsys_controls
  tier1
  tier2
  tier3
  vgui_controls
  vpklib
  vtf
)

if (NOT SE_OS_LINUX)
  target_link_libraries(gameUI PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(gameUI PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(gameUI PRIVATE
    ${SE_ROOT_DIR}/thirdparty/linux64/libcryptopp.a
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
    rt
  )
endif()

if (SE_OS_MACOS)
  target_link_libraries(gameUI PRIVATE
    ${SE_ROOT_DIR}/thirdparty/libcryptopp.a
    breakpad
    coroutine_osx
    iconv
    z
  )
endif()

if (SE_OS_POSIX)
  target_include_directories(gameUI PRIVATE
    ${SE_ROOT_DIR}/thirdparty/SDL/include
  )
  target_link_libraries(gameUI PRIVATE
    ${SE_ROOT_DIR}/thirdparty/libpng/out/Release/libpng16_static.a
    ${SE_ROOT_DIR}/thirdparty/libjpeg-turbo/out/Release/jpeg-static.a
    ${SE_ROOT_DIR}/thirdparty/SDL/out/Release/SDL3.a
    ${SE_ROOT_DIR}/thirdparty/zlib/out/Release/libzs.a
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(gameUI PRIVATE
    Gdi32
    Shell32
    Shlwapi
    Ws2_32
    User32
    ${SE_ROOT_DIR}/thirdparty/libjpeg-turbo/out/Release/jpeg-static.lib
    ${SE_ROOT_DIR}/thirdparty/libpng/out/Release/libpng16_static.lib
    ${SE_ROOT_DIR}/thirdparty/zlib/out/Release/libzs.lib
  )
  target_link_libraries(gameUI PRIVATE
    $<$<CONFIG:Debug>:${SE_ROOT_DIR}/thirdparty/cryptopp/x64/Output/Debug/cryptlib.lib>
  )
  target_link_libraries(gameUI PRIVATE
    $<$<NOT:$<CONFIG:Debug>>:${SE_ROOT_DIR}/thirdparty/cryptopp/x64/Output/Release/cryptlib.lib>
  )
endif()
