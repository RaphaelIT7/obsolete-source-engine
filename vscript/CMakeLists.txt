# Converted from vscript/vscript.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(vscript OUTPUT WIN bin/${SE_PLATSUBDIR}/vscript.dll LINUX bin/vscript64.so MAC bin/vscript.dylib)

target_sources(vscript PRIVATE
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  languages/lua/vlua/int64.cpp
  languages/lua/vlua/qangle.cpp
  languages/lua/vlua/quaternion.cpp
  languages/lua/vlua/uint64.cpp
  languages/lua/vlua/vec2.cpp
  languages/lua/vlua/vec3.cpp
  languages/lua/vlua/vec4.cpp
  languages/lua/vlua/vlua.cpp
  languages/squirrel/sqdbg/sqdbgserver.cpp
  languages/squirrel/sqdbg/sqrdbg.cpp
  languages/squirrel/sqplus/SqPlus.cpp
  languages/squirrel/sqplus/SquirrelBindingsUtils.cpp
  languages/squirrel/sqplus/SquirrelObject.cpp
  languages/squirrel/sqplus/SquirrelVM.cpp
  languages/squirrel/vsquirrel/vsq_vec3.cpp
  languages/squirrel/vsquirrel/vsquirrel.cpp
  vscript.cpp
  ${SE_ROOT_DIR}/public/vscript/ivscript.h
  ${SE_ROOT_DIR}/public/vscript/vscript_templates.h
  languages/lua/vlua/int64.h
  languages/lua/vlua/qangle.h
  languages/lua/vlua/quaternion.h
  languages/lua/vlua/uint64.h
  languages/lua/vlua/vec2.h
  languages/lua/vlua/vec3.h
  languages/lua/vlua/vec4.h
  languages/lua/vlua/vlua.h
  languages/squirrel/include/sqdbgserver.h
  languages/squirrel/include/sqrdbg.h
  languages/squirrel/sqplus/sqplus.h
  languages/squirrel/sqplus/SqPlusConst.h
  languages/squirrel/sqplus/sqplusWin32.h
  languages/squirrel/sqplus/SquirrelBindingsUtils.h
  languages/squirrel/sqplus/SquirrelBindingsUtilsWin32.h
  languages/squirrel/sqplus/SquirrelObject.h
  languages/squirrel/sqplus/SquirrelVM.h
  languages/squirrel/vsquirrel/vsq_vec3.h
  languages/squirrel/vsquirrel/vsquirrel.h
)

if (SE_OS_WIN)
  target_sources(vscript PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
    languages/squirrel/sqplus/SquirrelBindingsUtilsWin32.cpp
  )
endif()

target_compile_definitions(vscript PRIVATE
  VSCRIPT_DLL_EXPORT
  LUA_MOD_CASE_INSENSITIVE
)
target_include_directories(vscript PRIVATE
  ${SE_ROOT_DIR}/thirdparty/lua/lua-5.4.7/include
  ${SE_ROOT_DIR}/thirdparty/squirrel/include
  languages/squirrel/include
  languages/squirrel/sqplus
)
target_link_libraries(vscript PRIVATE
  mathlib
  tier1
)

if (NOT SE_OS_LINUX)
  target_link_libraries(vscript PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(vscript PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(vscript PRIVATE
    -L../lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(vscript PRIVATE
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
  target_link_libraries(vscript PRIVATE
    breakpad
    coroutine_osx
    iconv
  )
endif()

if (SE_OS_POSIX)
  target_link_libraries(vscript PRIVATE
    ${SE_ROOT_DIR}/thirdparty/lua/out/lua-5.4.7/Release/lua_shared.a
    ${SE_ROOT_DIR}/thirdparty/squirrel/out/lib/Release/squirrel3.a
    ${SE_ROOT_DIR}/thirdparty/squirrel/out/lib/Release/sqstdlib3.a
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(vscript PRIVATE
    LUA_BUILD_AS_DLL=1
  )
  target_link_libraries(vscript PRIVATE
    ${SE_ROOT_DIR}/thirdparty/lua/out/lua-5.4.7/Release/lua_shared.lib
    ${SE_ROOT_DIR}/thirdparty/squirrel/out/lib/Release/squirrel3.lib
    ${SE_ROOT_DIR}/thirdparty/squirrel/out/lib/Release/sqstdlib3.lib
  )
  target_link_libraries(vscript PRIVATE
    $<$<CONFIG:Debug>:${SE_ROOT_DIR}/thirdparty/lua/out/lua-5.4.7/Debug/lua_shared.lib>
    $<$<CONFIG:Debug>:${SE_ROOT_DIR}/thirdparty/squirrel/out/lib/Debug/squirrel3.lib>
    $<$<CONFIG:Debug>:${SE_ROOT_DIR}/thirdparty/squirrel/out/lib/Debug/sqstdlib3.lib>
  )
endif()

if (SE_OS_WIN)
  set_source_files_properties(languages/lua/vlua/vlua.cpp
    TARGET_DIRECTORY vscript
    PROPERTIES INCLUDE_DIRECTORIES ${SE_ROOT_DIR}/thirdparty/lua/lua-5.4.7/src
  )
endif()

if (SE_OS_WIN)
  set_source_files_properties(languages/squirrel/sqplus/SqPlus.cpp
    TARGET_DIRECTORY vscript
    PROPERTIES COMPILE_DEFINITIONS PROTECTED_THINGS_DISABLE
  )
endif()

if (SE_OS_WIN)
  set_source_files_properties(languages/squirrel/sqplus/SquirrelBindingsUtils.cpp
    TARGET_DIRECTORY vscript
    PROPERTIES COMPILE_DEFINITIONS PROTECTED_THINGS_DISABLE
  )
endif()

if (SE_OS_WIN)
  set_source_files_properties(languages/squirrel/sqplus/SquirrelBindingsUtilsWin32.cpp
    TARGET_DIRECTORY vscript
    PROPERTIES COMPILE_DEFINITIONS PROTECTED_THINGS_DISABLE
    INCLUDE_DIRECTORIES ${SE_ROOT_DIR}/vscript/languages/squirrel3/include
  )
endif()

if (SE_OS_WIN)
  set_source_files_properties(languages/squirrel/sqplus/SquirrelObject.cpp
    TARGET_DIRECTORY vscript
    PROPERTIES COMPILE_DEFINITIONS PROTECTED_THINGS_DISABLE
  )
endif()

if (SE_OS_WIN)
  set_source_files_properties(languages/squirrel/sqplus/SquirrelVM.cpp
    TARGET_DIRECTORY vscript
    PROPERTIES COMPILE_DEFINITIONS PROTECTED_THINGS_DISABLE
  )
endif()

if (SE_OS_WIN)
  set_source_files_properties(languages/squirrel/sqdbg/sqdbgserver.cpp
    TARGET_DIRECTORY vscript
    PROPERTIES COMPILE_DEFINITIONS PROTECTED_THINGS_DISABLE
  )
endif()

if (SE_OS_WIN)
  set_source_files_properties(languages/squirrel/sqdbg/sqrdbg.cpp
    TARGET_DIRECTORY vscript
    PROPERTIES COMPILE_DEFINITIONS PROTECTED_THINGS_DISABLE
  )
endif()


if (SE_OS_WIN)
  se_copy_after_build(vscript DESTINATION ${SE_GAME_DIR}/bin/${SE_PLATSUBDIR} FILES
    ${SE_ROOT_DIR}/thirdparty/lua/out/lua-5.4.7/$<IF:$<CONFIG:Debug>,Debug,Release>/lua_shared.dll
    ${SE_ROOT_DIR}/thirdparty/squirrel/out/bin/$<IF:$<CONFIG:Debug>,Debug,Release>/squirrel3.dll
    ${SE_ROOT_DIR}/thirdparty/squirrel/out/bin/$<IF:$<CONFIG:Debug>,Debug,Release>/sqstdlib3.dll)
endif()
