# Converted from vgui2/vlocalize/vlocalize.vpc (VPC). Platforms: win.

se_add_executable(vlocalize WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/vlocalize.exe)

target_sources(vlocalize PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  CreateTokenDialog.cpp
  LocalizationDialog.cpp
  main.cpp
  ${SE_ROOT_DIR}/public/appframework/IAppSystem.h
  ${SE_ROOT_DIR}/public/filesystem.h
  ${SE_ROOT_DIR}/public/mathlib/vector2d.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/fasttimer.h
  ${SE_ROOT_DIR}/public/tier0/platform.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlrbtree.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/public/vgui/Dar.h
  ${SE_ROOT_DIR}/public/vgui/IClientPanel.h
  ${SE_ROOT_DIR}/public/vgui/IHTML.h
  ${SE_ROOT_DIR}/public/vgui/ILocalize.h
  ${SE_ROOT_DIR}/public/vgui/IScheme.h
  ${SE_ROOT_DIR}/public/vgui/ISurface.h
  ${SE_ROOT_DIR}/public/vgui/IVGui.h
  ${SE_ROOT_DIR}/public/vgui/KeyCode.h
  ${SE_ROOT_DIR}/public/vgui/MouseCode.h
  ${SE_ROOT_DIR}/public/vgui/VGUI.h
  ${SE_ROOT_DIR}/public/vgui_controls/Button.h
  ${SE_ROOT_DIR}/public/vgui_controls/Controls.h
  ${SE_ROOT_DIR}/public/vgui_controls/EditablePanel.h
  ${SE_ROOT_DIR}/public/vgui_controls/FileOpenDialog.h
  ${SE_ROOT_DIR}/public/vgui_controls/FocusNavGroup.h
  ${SE_ROOT_DIR}/public/vgui_controls/Frame.h
  ${SE_ROOT_DIR}/public/vgui_controls/Label.h
  ${SE_ROOT_DIR}/public/vgui_controls/ListPanel.h
  ${SE_ROOT_DIR}/public/vgui_controls/Menu.h
  ${SE_ROOT_DIR}/public/vgui_controls/MenuButton.h
  ${SE_ROOT_DIR}/public/vgui_controls/MessageBox.h
  ${SE_ROOT_DIR}/public/vgui_controls/Panel.h
  ${SE_ROOT_DIR}/public/vgui_controls/PHandle.h
  ${SE_ROOT_DIR}/public/vgui_controls/TextEntry.h
  ${SE_ROOT_DIR}/public/vstdlib/vstdlib.h
  ${SE_ROOT_DIR}/public/winlite.h
  CreateTokenDialog.h
  LocalizationDialog.h
)

target_compile_definitions(vlocalize PRIVATE
  EXENAME=vlocalize
  BINK_VIDEO
  AVI_VIDEO
  WMV_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
)
target_link_libraries(vlocalize PRIVATE
  odbc32
  odbccp32
  WS2_32
  appframework
  mathlib
  tier0
  tier1
  tier2
  tier3
  vgui_controls
  vstdlib
)

if (SE_OS_WIN)
  target_link_options(vlocalize PRIVATE /NXCOMPAT)
endif()
