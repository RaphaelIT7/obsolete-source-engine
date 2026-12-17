# Converted from utils/dmxedit/dmxedit.vpc (VPC). Platforms: win.

se_add_executable(dmxedit CONSOLE OUTPUT WIN bin/${SE_PLATSUBDIR}/dmxedit.exe)

target_sources(dmxedit PRIVATE
  ${SE_ROOT_DIR}/build/win/resource_scripts/windows_app_base.rc
  ${SE_ROOT_DIR}/public/interpolatortypes.cpp
  ${SE_ROOT_DIR}/public/movieobjects/movieobjects.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/utils/common/tools_minidump.cpp
  dmxedit.cpp
  luamain.cpp
  winstuff.cpp
  ${SE_ROOT_DIR}/public/interpolatortypes.h
  ${SE_ROOT_DIR}/utils/common/tools_minidump.h
  dmxedit.h
  doit.h
)

target_compile_definitions(dmxedit PRIVATE
  EXENAME=dmxedit
  LUA_BUILD_AS_DLL=1
)
target_include_directories(dmxedit PRIVATE
  ${SE_ROOT_DIR}/thirdparty/lua/lua-5.4.7/include
)
target_link_libraries(dmxedit PRIVATE
  Advapi32
  User32
  ${SE_ROOT_DIR}/thirdparty/lua/out/lua-5.4.7/Release/lua_shared.lib
  appframework
  datamodel
  dmserializers
  mathlib
  movieobjects
  tier0
  tier1
  tier2
  tier3
  vstdlib
)
target_link_libraries(dmxedit PRIVATE
  $<$<CONFIG:Debug>:${SE_ROOT_DIR}/thirdparty/lua/out/lua-5.4.7/Debug/lua_shared.lib>
)

if (SE_OS_WIN)
  target_link_options(dmxedit PRIVATE /NXCOMPAT)
endif()


if (SE_OS_WIN)
  se_copy_after_build(dmxedit DESTINATION ${SE_GAME_DIR}/bin/${SE_PLATSUBDIR} FILES
    ${SE_ROOT_DIR}/thirdparty/lua/out/lua-5.4.7/$<IF:$<CONFIG:Debug>,Debug,Release>/lua_shared.dll)
endif()
