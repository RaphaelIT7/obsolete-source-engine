# Converted from tier0/tier0.vpc (VPC). Platforms: win, linux, mac.

se_add_shared_library(tier0 OUTPUT WIN bin/${SE_PLATSUBDIR}/tier0.dll LINUX bin/libtier064.so MAC bin/libtier0.dylib)

target_sources(tier0 PRIVATE
  assert_dialog.cpp
  commandline.cpp
  cpu.cpp
  cpu_usage.cpp
  cpumonitoring.cpp
  dbg.cpp
  dynfunction.cpp
  fasttimer.cpp
  mem.cpp
  mem_helpers.cpp
  memdbg.cpp
  memstd.cpp
  memvalidate.cpp
  minidump.cpp
  pch_tier0.cpp
  PMELib.cpp
  progressbar.cpp
  scoped_breakpad_handler.cpp
  security.cpp
  stacktools.cpp
  systeminformation.cpp
  thread.cpp
  threadtools.cpp
  tier0_strtools.cpp
  vprof.cpp
  win32consoleio.cpp
  ${SE_ROOT_DIR}/common/windows/dpi_wnd_behavior.h
  ${SE_ROOT_DIR}/public/tier0/basetypes.h
  ${SE_ROOT_DIR}/public/tier0/commonmacros.h
  ${SE_ROOT_DIR}/public/tier0/cpumonitoring.h
  ${SE_ROOT_DIR}/public/tier0/dbg.h
  ${SE_ROOT_DIR}/public/tier0/dbgflag.h
  ${SE_ROOT_DIR}/public/tier0/etwprof.h
  ${SE_ROOT_DIR}/public/tier0/EventMasks.h
  ${SE_ROOT_DIR}/public/tier0/EventModes.h
  ${SE_ROOT_DIR}/public/tier0/fasttimer.h
  ${SE_ROOT_DIR}/public/tier0/ia32detect.h
  ${SE_ROOT_DIR}/public/tier0/icommandline.h
  ${SE_ROOT_DIR}/public/tier0/IOCTLCodes.h
  ${SE_ROOT_DIR}/public/tier0/K8PerformanceCounters.h
  ${SE_ROOT_DIR}/public/tier0/l2cache.h
  ${SE_ROOT_DIR}/public/tier0/mem.h
  ${SE_ROOT_DIR}/public/tier0/memalloc.h
  ${SE_ROOT_DIR}/public/tier0/memdbgoff.h
  ${SE_ROOT_DIR}/public/tier0/memdbgon.h
  ${SE_ROOT_DIR}/public/tier0/minidump.h
  ${SE_ROOT_DIR}/public/tier0/P4PerformanceCounters.h
  ${SE_ROOT_DIR}/public/tier0/P5P6PerformanceCounters.h
  ${SE_ROOT_DIR}/public/tier0/platform.h
  ${SE_ROOT_DIR}/public/tier0/PMELib.h
  ${SE_ROOT_DIR}/public/tier0/progressbar.h
  ${SE_ROOT_DIR}/public/tier0/protected_things.h
  ${SE_ROOT_DIR}/public/tier0/scoped_breakpad_handler.h
  ${SE_ROOT_DIR}/public/tier0/systeminformation.h
  ${SE_ROOT_DIR}/public/tier0/threadtools.h
  ${SE_ROOT_DIR}/public/tier0/tslist.h
  ${SE_ROOT_DIR}/public/tier0/validator.h
  ${SE_ROOT_DIR}/public/tier0/valobject.h
  ${SE_ROOT_DIR}/public/tier0/valve_off.h
  ${SE_ROOT_DIR}/public/tier0/valve_on.h
  ${SE_ROOT_DIR}/public/tier0/vcr_shared.h
  ${SE_ROOT_DIR}/public/tier0/vcrmode.h
  ${SE_ROOT_DIR}/public/tier0/vprof.h
  ${SE_ROOT_DIR}/public/tier0/wchartypes.h
  ${SE_ROOT_DIR}/public/tier0/xbox_codeline_defines.h
  mem_helpers.h
  resource.h
  stdafx.h
)

if (SE_OS_LINUX)
  target_sources(tier0 PRIVATE
    ${SE_ROOT_DIR}/tier1/pathmatch.cpp
  )
endif()

if (SE_OS_POSIX)
  target_sources(tier0 PRIVATE
    ${SE_ROOT_DIR}/public/tier0/memoverride.cpp
    cpu_posix.cpp
    platform_posix.cpp
    pme_posix.cpp
    vcrmode_posix.cpp
  )
endif()

if (SE_OS_WIN)
  target_sources(tier0 PRIVATE
    ${SE_ROOT_DIR}/build/win/resource_scripts/windows_dll_base.rc
    ${SE_ROOT_DIR}/common/debug_dll_check.cpp
    ${SE_ROOT_DIR}/common/windows/dpi_wnd_behavior.cpp
    assert_dialog.rc
    etwprof.cpp
    platform.cpp
    pme.cpp
    vcrmode.cpp
  )
endif()

target_compile_definitions(tier0 PRIVATE
  TIER0_DLL_EXPORT
)
target_include_directories(tier0 PRIVATE
  ${SE_ROOT_DIR}/thirdparty/breakpad/src
)
target_link_libraries(tier0 PRIVATE
  breakpad
)

if (SE_OS_LINUX)
  target_compile_options(tier0 PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(tier0 PRIVATE
    rt
  )
  target_link_options(tier0 PRIVATE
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

if (SE_OS_WIN)
  target_include_directories(tier0 PRIVATE
    ${SE_ROOT_DIR}/thirdparty/SDL
    ${SE_ROOT_DIR}/thirdparty/SDL/include
  )
  target_link_libraries(tier0 PRIVATE
    Advapi32
    gdi32
    ws2_32
    Comctl32
    Dwmapi
    Wininet
    ${SE_ROOT_DIR}/thirdparty/SDL/out/SDL3.lib
  )
endif()

if (SE_OS_WIN)
  target_link_options(tier0 PRIVATE /DELAYLOAD:User32.dll)
  target_link_libraries(tier0 PRIVATE delayimp)
endif()

se_target_precompile_header(tier0 stdafx.h)
set_source_files_properties(
  ${SE_ROOT_DIR}/common/debug_dll_check.cpp
  PMELib.cpp
  TARGET_DIRECTORY tier0
  PROPERTIES SKIP_PRECOMPILE_HEADERS ON)
