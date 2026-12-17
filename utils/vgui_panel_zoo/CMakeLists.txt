# Converted from utils/vgui_panel_zoo/panel_zoo.vpc (VPC). Platforms: win, linux.

se_add_executable(panel_zoo WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/panel_zoo.exe LINUX panel_zoo)

target_sources(panel_zoo PRIVATE
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  AnimatingImagePanelDemo.cpp
  ButtonDemo.cpp
  ButtonDemo2.cpp
  CascadingMenu.cpp
  CControlCatalog.cpp
  CheckButtonDemo.cpp
  ComboBox2.cpp
  ComboBoxDemo.cpp
  DefaultColors.cpp
  DemoPage.cpp
  EditablePanel2Demo.cpp
  EditablePanelDemo.cpp
  FileOpenDialogDemo.cpp
  FrameDemo.cpp
  HTMLDemo.cpp
  HTMLDemo2.cpp
  ImageDemo.cpp
  ImagePanelDemo.cpp
  Label2Demo.cpp
  LabelDemo.cpp
  ListPanelDemo.cpp
  MenuBarDemo.cpp
  MenuDemo.cpp
  MenuDemo2.cpp
  MessageBoxDemo.cpp
  ProgressBarDemo.cpp
  QueryBoxDemo.cpp
  RadioButtonDemo.cpp
  SampleButtons.cpp
  SampleCheckButtons.cpp
  SampleDropDowns.cpp
  SampleEditFields.cpp
  SampleListCategories.cpp
  SampleListPanelBoth.cpp
  SampleListPanelColumns.cpp
  SampleMenus.cpp
  SampleRadioButtons.cpp
  SampleSliders.cpp
  SampleTabs.cpp
  ScrollBar2Demo.cpp
  ScrollBarDemo.cpp
  testfile.cpp
  TextEntryDemo.cpp
  TextEntryDemo2.cpp
  TextEntryDemo3.cpp
  TextEntryDemo4.cpp
  TextEntryDemo5.cpp
  TextImageDemo.cpp
  ToggleButtonDemo.cpp
  TooltipDemo.cpp
  WizardPanelDemo.cpp
  ${SE_ROOT_DIR}/public/tier1/interface.h
  CControlCatalog.h
  DemoPage.h
  MenuDemo.h
  SampleListPanelBoth.h
)

if (SE_OS_WIN)
  target_sources(panel_zoo PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  )
endif()

target_compile_definitions(panel_zoo PRIVATE
  EXENAME=panel_zoo
  BINK_VIDEO
  _XM_SSE3_INTRINSICS_
  _XM_SSE4_INTRINSICS_
)
target_include_directories(panel_zoo PRIVATE
  ${SE_ROOT_DIR}/vgui2/vlocalize
  ${SE_ROOT_DIR}/vgui2/controls
  ${SE_ROOT_DIR}/vgui2/include
)
target_link_libraries(panel_zoo PRIVATE
  appframework
  mathlib
  tier2
  tier3
  vgui_controls
)

if (SE_OS_LINUX)
  target_compile_definitions(panel_zoo PRIVATE
    GL_GLEXT_PROTOTYPES
    DX_TO_GL_ABSTRACTION
    USE_SDL
  )
  target_include_directories(panel_zoo PRIVATE
    ${SE_ROOT_DIR}/thirdparty/SDL
  )
  target_link_libraries(panel_zoo PRIVATE
    thirdparty/gperftools-2.0/.libs
    -ltcmalloc_minimal
    lib/public/linux64
    -lsteam_api
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(panel_zoo PRIVATE
    AVI_VIDEO
    WMV_VIDEO
  )
  target_link_libraries(panel_zoo PRIVATE
    tier0
    tier1
    vstdlib
  )
  # not in the repo, VPC cant link these either
  target_link_options(panel_zoo PRIVATE
    ${SE_ROOT_DIR}/lib/public/x64/steam_api.lib
  )
  target_link_libraries(panel_zoo PRIVATE
    $<$<CONFIG:Debug>:${SE_ROOT_DIR}/thirdparty/protobuf/vsprojects/x64/Debug/libprotobuf.lib>
  )
  target_link_libraries(panel_zoo PRIVATE
    $<$<NOT:$<CONFIG:Debug>>:${SE_ROOT_DIR}/thirdparty/protobuf/vsprojects/x64/Release/libprotobuf.lib>
  )
endif()

if (SE_OS_WIN)
  target_link_options(panel_zoo PRIVATE /NXCOMPAT)
endif()
