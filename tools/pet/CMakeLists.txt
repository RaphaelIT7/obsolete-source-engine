# Converted from tools/pet/pet.vpc (VPC). Platforms: win.

se_add_shared_library(pet OUTPUT WIN bin/${SE_PLATSUBDIR}/tools/${SE_PLATSUBDIR}/pet.dll)

target_sources(pet PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/registry.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/public/vgui_controls/vgui_controls.cpp
  particlesystemdefinitionbrowser.cpp
  particlesystempropertiescontainer.cpp
  petdoc.cpp
  pettool.cpp
  ${SE_ROOT_DIR}/public/mathlib/mathlib.h
  particlesystemdefinitionbrowser.h
  particlesystempropertiescontainer.h
  petdoc.h
  pettool.h
)

target_compile_definitions(pet PRIVATE
  PET_EXPORTS
)
target_include_directories(pet PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${SE_ROOT_DIR}/game/shared
)
target_link_libraries(pet PRIVATE
  Psapi
  Shell32
  User32
  datamodel
  dme_controls
  dmserializers
  dmxloader
  mathlib
  matsys_controls
  movieobjects
  particles
  sfmobjects
  tier0
  tier1
  tier2
  tier3
  toolutils
  vgui_controls
  vstdlib
)
