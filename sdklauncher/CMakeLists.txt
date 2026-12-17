# Converted from sdklauncher/SDKLauncher.vpc (VPC). Platforms: win.

se_add_executable(SDKLauncher WIN32 OUTPUT WIN bin/${SE_PLATSUBDIR}/SDKLauncher.exe)

target_sources(SDKLauncher PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/common/ConfigManager.cpp
  ${SE_ROOT_DIR}/common/SourceAppInfo.cpp
  ${SE_ROOT_DIR}/public/filesystem_init.cpp
  ${SE_ROOT_DIR}/public/registry.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  configs.cpp
  CreateModWizard.cpp
  Main.cpp
  min_footprint_files.cpp
  ModConfigsHelper.cpp
  ModWizard_CopyFiles.cpp
  ModWizard_Finished.cpp
  ModWizard_GetModInfo.cpp
  ModWizard_Intro.cpp
  ModWizard_TemplateOptions.cpp
  script1.rc
  SDKLauncherDialog.cpp
  ${SE_ROOT_DIR}/common/ConfigManager.h
  ${SE_ROOT_DIR}/public/filesystem_init.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  configs.h
  CreateModWizard.h
  min_footprint_files.h
  ModConfigsHelper.h
  ModWizard_CopyFiles.h
  ModWizard_GetModInfo.h
  ModWizard_Intro.h
  ModWizard_TemplateOptions.h
  sdklauncher_main.h
  SDKLauncherDialog.h
)

target_compile_definitions(SDKLauncher PRIVATE
  EXENAME=SDKLauncher
  VERSION_SAFE_STEAM_API_INTERFACES
)
se_remove_compile_definitions(SDKLauncher NO_STEAM FRAME_POINTER_OMISSION_DISABLED DEV_BUILD VPC)
target_link_libraries(SDKLauncher PRIVATE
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
# not in the repo, VPC cant link these either
target_link_options(SDKLauncher PRIVATE
  ${SE_ROOT_DIR}/lib/public/x64/steam_api.lib
)

if (SE_OS_WIN)
  target_link_options(SDKLauncher PRIVATE /NXCOMPAT)
endif()
