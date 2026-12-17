# Converted from materialsystem/stdshaders/stdshader_dbg.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(stdshader_dbg OUTPUT WIN bin/${SE_PLATSUBDIR}/stdshader_dbg.dll LINUX bin/stdshader_dbg64.so MAC bin/stdshader_dbg.dylib)

target_sources(stdshader_dbg PRIVATE
  BaseVSShader.cpp
  debugdepth.cpp
  DebugDrawEnvmapMask.cpp
  debugluxel.cpp
  debugnormalmap.cpp
  debugtangentspace.cpp
  fillrate.cpp
  ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
  ${SE_ROOT_DIR}/materialsystem/shader_dll_verify.h
  BaseVSShader.h
)

if (SE_OS_WIN)
  target_sources(stdshader_dbg PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
    ${SE_ROOT_DIR}/materialsystem/shader_dll_verify.cpp
  )
endif()

target_compile_definitions(stdshader_dbg PRIVATE
  STDSHADER_DBG_DLL_EXPORT
  FAST_MATERIALVAR_ACCESS
)
target_include_directories(stdshader_dbg PRIVATE
  include
)
target_link_libraries(stdshader_dbg PRIVATE
  mathlib
  shaderlib
  tier1
  tier2
)

if (NOT SE_OS_LINUX)
  target_link_libraries(stdshader_dbg PRIVATE
    tier0
    vstdlib
  )
endif()

if (SE_OS_LINUX)
  target_compile_options(stdshader_dbg PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(stdshader_dbg PRIVATE
    lib/public/linux64
    -ltier064
    -lvstdlib64
  )
  target_link_options(stdshader_dbg PRIVATE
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
  target_link_libraries(stdshader_dbg PRIVATE
    breakpad
    coroutine_osx
  )
endif()

if (SE_OS_POSIX)
  target_include_directories(stdshader_dbg PRIVATE
    dbg
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(stdshader_dbg PRIVATE
    version
    WinMM
  )
endif()

if (SE_OS_WIN)
  target_include_directories(stdshader_dbg PRIVATE
    $<$<COMPILE_LANGUAGE:RC>:${SE_ROOT_DIR}/materialsystem/stdshaders/dbg>
  )
endif()
