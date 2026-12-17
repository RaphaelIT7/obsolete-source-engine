# Converted from tools/toolutils/toolutils.vpc (VPC). Platforms: win.

se_add_static_library(toolutils )

target_sources(toolutils PRIVATE
  ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  attributeelementchoicelist.cpp
  basepropertiescontainer.cpp
  basestatusbar.cpp
  BaseToolSystem.cpp
  ConsolePage.cpp
  miniviewport.cpp
  recentfilelist.cpp
  savewindowpositions.cpp
  tool_main.cpp
  tooleditmenubutton.cpp
  ToolFileMenuButton.cpp
  ToolHelpMenuButton.cpp
  toolmenubar.cpp
  ToolMenuButton.cpp
  ToolSwitchMenuButton.cpp
  ToolUI.cpp
  vgui_tools.cpp
  ${SE_ROOT_DIR}/public/toolutils/AttributeElementChoiceList.h
  ${SE_ROOT_DIR}/public/toolutils/basepropertiescontainer.h
  ${SE_ROOT_DIR}/public/toolutils/basestatusbar.h
  ${SE_ROOT_DIR}/public/toolutils/BaseToolSystem.h
  ${SE_ROOT_DIR}/public/toolutils/DmeMdlRenderable.h
  ${SE_ROOT_DIR}/public/toolutils/DmeRenderable.h
  ${SE_ROOT_DIR}/public/toolutils/enginetools_int.h
  ${SE_ROOT_DIR}/public/toolutils/miniviewport.h
  ${SE_ROOT_DIR}/public/toolutils/recentfilelist.h
  ${SE_ROOT_DIR}/public/toolutils/savewindowpositions.h
  ${SE_ROOT_DIR}/public/toolutils/ToolEditMenuButton.h
  ${SE_ROOT_DIR}/public/toolutils/ToolFileMenuButton.h
  ${SE_ROOT_DIR}/public/toolutils/ToolHelpMenuButton.h
  ${SE_ROOT_DIR}/public/toolutils/toolmenubar.h
  ${SE_ROOT_DIR}/public/toolutils/ToolMenuButton.h
  ${SE_ROOT_DIR}/public/toolutils/ToolSwitchMenuButton.h
  ${SE_ROOT_DIR}/public/toolutils/vgui_tools.h
  ToolUI.h
)
