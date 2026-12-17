# Converted from tracker/AdminServer/adminserver.vpc (VPC). Platforms: win.

se_add_shared_library(adminserver OUTPUT WIN bin/${SE_PLATSUBDIR}/adminserver.dll)

target_sources(adminserver PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/common/vgui/vgui_basebudgetpanel.cpp
  ${SE_ROOT_DIR}/common/vgui/vgui_budgetbargraphpanel.cpp
  ${SE_ROOT_DIR}/common/vgui/vgui_budgethistorypanel.cpp
  ${SE_ROOT_DIR}/common/vgui/vgui_budgetpanelshared.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  AdminServer.cpp
  BanContextMenu.cpp
  BanPanel.cpp
  BudgetPanelContainer.cpp
  ChatPanel.cpp
  ConfigPanel.cpp
  DialogAddBan.cpp
  DialogCvarChange.cpp
  GamePanelInfo.cpp
  GraphPanel.cpp
  MapCycleEditDialog.cpp
  PlayerContextMenu.cpp
  PlayerListCompare.cpp
  PlayerPanel.cpp
  RawLogPanel.cpp
  RemoteServer.cpp
  ServerConfigPanel.cpp
  serverinfopanel.cpp
  TokenLine.cpp
  VarEditDialog.cpp
  VarListPropertyPage.cpp
  ${SE_ROOT_DIR}/tracker/common/msgbuffer.cpp
  ${SE_ROOT_DIR}/common/igameserverdata.h
  ${SE_ROOT_DIR}/common/ivprofexport.h
  ${SE_ROOT_DIR}/common/vgui/vgui_basebudgetpanel.h
  ${SE_ROOT_DIR}/common/vgui/vgui_budgetbargraphpanel.h
  ${SE_ROOT_DIR}/common/vgui/vgui_budgethistorypanel.h
  ${SE_ROOT_DIR}/common/vgui/vgui_budgetpanelshared.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/public/tier1/utllinkedlist.h
  ${SE_ROOT_DIR}/public/tier1/utlsymbol.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  AdminServer.h
  BanContextMenu.h
  BanPanel.h
  BudgetPanelContainer.h
  ChatPanel.h
  ConfigPanel.h
  DialogAddBan.h
  DialogCvarChange.h
  GamePanelInfo.h
  GraphPanel.h
  IManageServer.h
  MapCycleEditDialog.h
  PlayerContextMenu.h
  PlayerListCompare.h
  PlayerPanel.h
  RawLogPanel.h
  RemoteServer.h
  ServerConfigPanel.h
  serverinfopanel.h
  TokenLine.h
  VarEditDialog.h
  VarListPropertyPage.h
  ${SE_ROOT_DIR}/tracker/common/IServerRefreshResponse.h
  ${SE_ROOT_DIR}/tracker/common/msgbuffer.h
)

target_compile_definitions(adminserver PRIVATE
  ADMINSERVER_EXPORTS
  BUDGET_ADMIN_SERVER
)
target_link_libraries(adminserver PRIVATE
  Ws2_32
  Shell32
  mathlib
  tier0
  tier1
  tier2
  tier3
  vgui_controls
  vstdlib
)
