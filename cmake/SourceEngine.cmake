# Copyright (c) 2026 The Source Authors.  All rights reserved.
#
# Base settings and helpers for every project. CMake version of vpc_scripts/source_*_base.vpc

include_guard(GLOBAL)

include(${CMAKE_CURRENT_LIST_DIR}/SourceEngineBase.cmake)

## Platform

if (CMAKE_SIZEOF_VOID_P EQUAL 8)
  set(SE_64BITS ON)
else()
  set(SE_64BITS OFF)
endif()

if (CMAKE_SYSTEM_PROCESSOR MATCHES "^(arm64|ARM64|aarch64)$")
  set(SE_ARM64 ON)
else()
  set(SE_ARM64 OFF)
endif()

# $PLATSUBDIR from vpc_scripts/platform_dirs.vpc
if (SE_OS_WIN)
  if (SE_ARM64)
    set(SE_PLATSUBDIR "arm64")
  elseif (SE_64BITS)
    set(SE_PLATSUBDIR "x64")
  else()
    set(SE_PLATSUBDIR ".")
  endif()
  set(SE_PLATFORM WIN)
  set(SE_DLL_EXT ".dll")
  set(SE_EXTERNAL_DLL_EXT ".dll")
elseif (SE_OS_LINUX)
  if (SE_ARM64)
    set(SE_PLATSUBDIR "linux_arm64")
  elseif (SE_64BITS)
    set(SE_PLATSUBDIR "linux64")
  else()
    set(SE_PLATSUBDIR "linux32")
  endif()
  set(SE_PLATFORM LINUX)
  # engine loads <name>64.so on 64 bit linux
  if (SE_64BITS)
    set(SE_DLL_EXT "64.so")
  else()
    set(SE_DLL_EXT ".so")
  endif()
  set(SE_EXTERNAL_DLL_EXT ".so")
elseif (SE_OS_MACOS)
  if (SE_ARM64)
    set(SE_PLATSUBDIR "osx_arm64")
  else()
    set(SE_PLATSUBDIR "osx64")
  endif()
  set(SE_PLATFORM MAC)
  set(SE_DLL_EXT ".dylib")
  set(SE_EXTERNAL_DLL_EXT ".dylib")
else()
  message(FATAL_ERROR "[common]: Unsupported platform ${CMAKE_SYSTEM_NAME}.")
endif()

set(SE_GAME_DIR "${SE_ROOT_DIR}/../game" CACHE PATH
  "Game directory binaries get published to, same as VPC.")
get_filename_component(SE_GAME_DIR "${SE_GAME_DIR}" ABSOLUTE)

## Compiler settings

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_POSITION_INDEPENDENT_CODE ON)

if (SE_OS_WIN)
  # clang cant preprocess UTF-16 .rc files (MFC afxres.rc) for header deps
  set(CMAKE_NINJA_CMCLDEPS_RC OFF)
  # /MT and /MTd like VPC
  set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
  # /Z7, parallel builds cant share a pdb
  set(CMAKE_MSVC_DEBUG_INFORMATION_FORMAT "Embedded")
endif()

# Drop CMake's defaults, se_apply_base_settings sets everything
foreach (lang C CXX)
  set(CMAKE_${lang}_FLAGS "")
  set(CMAKE_${lang}_FLAGS_DEBUG "")
  set(CMAKE_${lang}_FLAGS_RELEASE "")
endforeach()
set(CMAKE_RC_FLAGS "")

option(SE_USE_PCH "Use precompiled headers where VPC does." ON)
option(SE_ENABLE_LTO "Link time optimization for Release (VPC /define:LTCG)." OFF)
option(SE_WARNINGS_AS_ERRORS "Treat compiler warnings as errors." OFF)
option(SE_RUN_NEWDAT "Write <exe>.md5 with newdat after linking executables, like VPC." ON)

if (SE_COMPILER_CLANG AND SE_OS_WIN)
  set(SE_CLANG_CL ON)
else()
  set(SE_CLANG_CL OFF)
endif()

if (SE_OS_WIN)
  set(SE_WIN_COMPILE_OPTIONS
    /W4
    /wd4100 /wd4127 /wd4201 /wd4324
    /GF
    /Gy
    /Gw
    /Oi
    /GR
    /EHsc
    /fp:fast
    /guard:cf
    /Zc:inline
    /Zc:__cplusplus
    /bigobj
    $<$<CONFIG:Debug>:/Od>
    $<$<NOT:$<CONFIG:Debug>>:/O2 /Ob2 /Ot /Oy->
  )
  if (SE_COMPILER_MSVC)
    list(APPEND SE_WIN_COMPILE_OPTIONS /MP /sdl /Zm200 $<$<CONFIG:Debug>:/RTC1> $<$<NOT:$<CONFIG:Debug>>:/Zo>)
  endif()
  if (SE_CLANG_CL)
    list(APPEND SE_WIN_COMPILE_OPTIONS
      # cl lets you use these intrinsics without asking, clang doesnt
      $<$<NOT:$<BOOL:${SE_ARM64}>>:-msse4.2 -mcx16>
      # Warnings
      -Wno-unused-parameter
      -Wno-unused-private-field
      -Wno-unused-function
      -Wno-unused-variable
      -Wno-unused-but-set-variable
      -Wno-unused-local-typedef
      -Wno-unused-value
      -Wno-sign-compare
      -Wno-missing-field-initializers
      -Wno-microsoft-cast
      -Wno-microsoft-enum-forward-reference
      -Wno-microsoft-template
      -Wno-microsoft-goto
      -Wno-microsoft-include
      -Wno-microsoft-exception-spec
      -Wno-invalid-offsetof
      -Wno-nonportable-include-path
      -Wno-pragma-pack
      -Wno-ignored-pragma-intrinsic
      -Wno-ignored-attributes
      -Wno-int-to-void-pointer-cast
      -Wno-deprecated-declarations
      -Wno-deprecated-copy
      -Wno-deprecated-copy-with-user-provided-dtor
      -Wno-c++11-narrowing
      -Wno-reorder-ctor
      -Wno-overloaded-virtual
      -Wno-inconsistent-missing-override
      -Wno-unknown-pragmas
      -Wno-switch
      -Wno-char-subscripts
      -Wno-null-conversion
      -Wno-tautological-compare
      -Wno-tautological-constant-out-of-range-compare
      -Wno-tautological-undefined-compare
      -Wno-undefined-var-template
      -Wno-writable-strings
      -Wno-dangling-else
      -Wno-parentheses
      -Wno-logical-op-parentheses
      -Wno-bitwise-op-parentheses
      -Wno-shift-op-parentheses
      -Wno-delete-non-abstract-non-virtual-dtor
      -Wno-delete-abstract-non-virtual-dtor
      -Wno-implicit-const-int-float-conversion
      -Wno-format-security
      -Wno-unused-command-line-argument
    )
  endif()
  if (SE_WARNINGS_AS_ERRORS)
    list(APPEND SE_WIN_COMPILE_OPTIONS /WX)
  endif()

  set(SE_WIN_LINK_OPTIONS
    /DEBUG
    /LARGEADDRESSAWARE
    /DYNAMICBASE
    /NXCOMPAT
    /guard:cf
    /INCREMENTAL:NO
    $<$<BOOL:${SE_64BITS}>:/HIGHENTROPYVA>
    # CRTs from the other config
    $<$<CONFIG:Debug>:/NODEFAULTLIB:libc.lib /NODEFAULTLIB:libcd.lib /NODEFAULTLIB:libcmt.lib /NODEFAULTLIB:libcpmt.lib /NODEFAULTLIB:libcpmt1.lib>
    $<$<NOT:$<CONFIG:Debug>>:/NODEFAULTLIB:libc.lib /NODEFAULTLIB:libcd.lib /NODEFAULTLIB:libcmtd.lib /NODEFAULTLIB:libcpmtd.lib /NODEFAULTLIB:libcpmtd0.lib /NODEFAULTLIB:libcpmtd1.lib>
    $<$<NOT:$<CONFIG:Debug>>:/OPT:REF /OPT:NOICF>
  )
else()
  set(SE_POSIX_COMPILE_OPTIONS
    -g
    -fvisibility=hidden
    -fvisibility-inlines-hidden
    -fno-strict-aliasing
    -ffast-math
    -fno-omit-frame-pointer
    $<$<NOT:$<BOOL:${SE_ARM64}>>:-msse4.2 -mcx16>
    $<$<CONFIG:Debug>:-O0>
    $<$<NOT:$<CONFIG:Debug>>:-O2>
    -Wno-unused-parameter
    -Wno-unknown-pragmas
    -Wno-invalid-offsetof
  )
  if (SE_WARNINGS_AS_ERRORS)
    list(APPEND SE_POSIX_COMPILE_OPTIONS -Werror)
  endif()
  set(SE_POSIX_LINK_OPTIONS)
endif()

## Helpers

# Base settings for a STATIC, SHARED or EXE project.
# VPC_NAME is what LIBNAME= / DLLNAME= get set to
function(se_apply_base_settings target kind)
  cmake_parse_arguments(PARSE_ARGV 2 ARG "" "VPC_NAME" "")
  if (NOT ARG_VPC_NAME)
    set(ARG_VPC_NAME ${target})
  endif()

  # projects inside submodules keep their CMakeLists.txt in cmake/projects and set SE_PROJECT_DIR
  if (SE_PROJECT_DIR)
    set(project_dir "${SE_PROJECT_DIR}")
  else()
    set(project_dir "${CMAKE_CURRENT_SOURCE_DIR}")
  endif()

  set(base "SE_BASE_${SE_PLATFORM}_${kind}")
  set(defs ${${base}_DEFINITIONS})
  foreach (def IN LISTS ${base}_DEFINITIONS_DEBUG)
    list(APPEND defs "$<$<CONFIG:Debug>:${def}>")
  endforeach()
  foreach (def IN LISTS ${base}_DEFINITIONS_RELEASE)
    list(APPEND defs "$<$<NOT:$<CONFIG:Debug>>:${def}>")
  endforeach()
  target_compile_definitions(${target} PRIVATE
    ${defs}
    "PROJECTDIR=\"${project_dir}\""
    _DLL_EXT=${SE_DLL_EXT}
    _EXTERNAL_DLL_EXT=${SE_EXTERNAL_DLL_EXT}
    VPCGAME=valve
    VPCGAMECAPS=VALVE
  )
  if (kind STREQUAL "STATIC")
    target_compile_definitions(${target} PRIVATE LIBNAME=${ARG_VPC_NAME})
  elseif (kind STREQUAL "SHARED")
    target_compile_definitions(${target} PRIVATE DLLNAME=${ARG_VPC_NAME})
  endif()
  # msbuild compiles from the project dir, code relies on it for "stdafx.h" and friends
  target_include_directories(${target} PRIVATE ${${base}_INCLUDES} ${project_dir})
  target_compile_options(${target} PRIVATE ${${base}_COMPILE_OPTIONS})
  if (NOT kind STREQUAL "STATIC")
    target_link_options(${target} PRIVATE ${${base}_LINK_OPTIONS})
  endif()

  if (SE_OS_WIN)
    # multi-byte character set
    target_compile_definitions(${target} PRIVATE _MBCS)
    target_compile_options(${target} PRIVATE $<$<COMPILE_LANGUAGE:C,CXX>:${SE_WIN_COMPILE_OPTIONS}>)
    if (NOT kind STREQUAL "STATIC")
      target_link_options(${target} PRIVATE ${SE_WIN_LINK_OPTIONS})
    endif()
    # .rc files want the project's resource.h and the generated version headers
    target_include_directories(${target} PRIVATE
      $<$<COMPILE_LANGUAGE:RC>:${project_dir}>
      $<$<COMPILE_LANGUAGE:RC>:${SE_BINARY_DIR}/build>
    )
    target_compile_definitions(${target} PRIVATE
      $<$<COMPILE_LANGUAGE:RC>:SE_PRODUCT_INTERNAL_NAME_STRING=\"$<TARGET_FILE_BASE_NAME:${target}>\">
      $<$<COMPILE_LANGUAGE:RC>:SE_PRODUCT_ORIGINAL_NAME_STRING=\"$<TARGET_FILE_NAME:${target}>\">
    )
  else()
    target_compile_options(${target} PRIVATE $<$<COMPILE_LANGUAGE:C,CXX>:${SE_POSIX_COMPILE_OPTIONS}>)
    if (NOT kind STREQUAL "STATIC")
      target_link_options(${target} PRIVATE ${SE_POSIX_LINK_OPTIONS})
    endif()
  endif()

  if (SE_ENABLE_LTO)
    set_property(TARGET ${target} PROPERTY INTERPROCEDURAL_OPTIMIZATION_RELEASE ON)
  endif()
endfunction()

# Where VPC publishes a module or exe. Paths are relative to SE_GAME_DIR unless absolute.
#   se_set_output(engine WIN bin/${SE_PLATSUBDIR}/engine.dll LINUX bin/engine64.so MAC bin/engine.dylib)
function(se_set_output target)
  cmake_parse_arguments(PARSE_ARGV 1 ARG "" "WIN;LINUX;MAC" "")
  set(path "${ARG_${SE_PLATFORM}}")
  if (NOT path)
    return()
  endif()
  if (NOT IS_ABSOLUTE "${path}")
    set(path "${SE_GAME_DIR}/${path}")
  endif()
  get_filename_component(dir "${path}" DIRECTORY)
  get_filename_component(file "${path}" NAME)
  string(FIND "${file}" "." dot)
  if (dot EQUAL -1)
    set(name "${file}")
    set(ext "")
  else()
    string(SUBSTRING "${file}" 0 ${dot} name)
    string(SUBSTRING "${file}" ${dot} -1 ext)
  endif()
  # $<1:> or multi config generators add a Debug/Release subdir
  set_target_properties(${target} PROPERTIES
    OUTPUT_NAME "${name}"
    PREFIX ""
    SUFFIX "${ext}"
    RUNTIME_OUTPUT_DIRECTORY "$<1:${dir}>"
    LIBRARY_OUTPUT_DIRECTORY "$<1:${dir}>"
    PDB_OUTPUT_DIRECTORY "$<1:${dir}>"
    # import libs, per target since every game has a client.dll
    ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/lib/${target}"
  )
  if (SE_OS_LINUX)
    set_target_properties(${target} PROPERTIES BUILD_RPATH "$ORIGIN;$ORIGIN/bin")
  elseif (SE_OS_MACOS)
    set_target_properties(${target} PROPERTIES BUILD_RPATH "@loader_path;@loader_path/bin")
  endif()
endfunction()

function(_se_parse_common target kind)
  cmake_parse_arguments(PARSE_ARGV 2 ARG "WIN32;CONSOLE" "NAME" "OUTPUT")
  set(vpc_name "${ARG_NAME}")
  if (ARG_OUTPUT)
    se_set_output(${target} ${ARG_OUTPUT})
    if (NOT vpc_name)
      # LIBNAME / DLLNAME follow the windows file name
      cmake_parse_arguments(OUT "" "WIN;LINUX;MAC" "" ${ARG_OUTPUT})
      if (OUT_WIN)
        get_filename_component(vpc_name "${OUT_WIN}" NAME_WE)
      endif()
    endif()
  endif()
  if (NOT vpc_name)
    set(vpc_name ${target})
  endif()
  se_apply_base_settings(${target} ${kind} VPC_NAME ${vpc_name})
endfunction()

# se_add_static_library(<target> [NAME <vpc name>])
function(se_add_static_library target)
  add_library(${target} STATIC)
  _se_parse_common(${target} STATIC ${ARGN})
  set_target_properties(${target} PROPERTIES ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/lib")
endfunction()

# se_add_shared_library(<target> [OUTPUT WIN <path> LINUX <path> MAC <path>])
function(se_add_shared_library target)
  add_library(${target} SHARED)
  _se_parse_common(${target} SHARED ${ARGN})
  if (SE_OS_WIN)
    target_link_options(${target} PRIVATE /MANIFEST:NO)
  endif()
endfunction()

# se_add_executable(<target> WIN32|CONSOLE [OUTPUT WIN <path> LINUX <path> MAC <path>])
function(se_add_executable target)
  cmake_parse_arguments(PARSE_ARGV 1 ARG "WIN32;CONSOLE" "" "")
  if (ARG_WIN32)
    add_executable(${target} WIN32)
  else()
    add_executable(${target})
  endif()
  _se_parse_common(${target} EXE ${ARGN})
  if (SE_OS_WIN)
    # source_exe_win_win32_base.vpc
    target_sources(${target} PRIVATE
      ${SE_ROOT_DIR}/build/win/manifests/supported-os.manifest
      ${SE_ROOT_DIR}/build/win/manifests/heap-type.manifest
      ${SE_ROOT_DIR}/build/win/manifests/dpi-aware.manifest
      ${SE_ROOT_DIR}/build/win/manifests/ultra-high-scroll-resolution.manifest
      ${SE_ROOT_DIR}/build/win/manifests/utf-8-code-page.manifest
      ${SE_BINARY_DIR}/manifests/enable-visual-styles.manifest
    )
    if (SE_RUN_NEWDAT AND NOT target STREQUAL "newdat")
      set_property(GLOBAL APPEND PROPERTY SE_NEWDAT_USERS ${target})
      add_custom_command(TARGET ${target} POST_BUILD
        COMMAND ${CMAKE_COMMAND} -DNEWDAT=${SE_GAME_DIR}/bin/${SE_PLATSUBDIR}/newdat.exe
                -DFILE=$<TARGET_FILE:${target}> -P ${SE_ROOT_DIR}/cmake/RunNewdat.cmake
        VERBATIM)
    endif()
  endif()
endfunction()

# For the few projects that dont get every base define
function(se_remove_compile_definitions target)
  get_target_property(defs ${target} COMPILE_DEFINITIONS)
  foreach (def IN LISTS ARGN)
    list(REMOVE_ITEM defs "${def}" "$<$<CONFIG:Debug>:${def}>" "$<$<NOT:$<CONFIG:Debug>>:${def}>")
  endforeach()
  set_property(TARGET ${target} PROPERTY COMPILE_DEFINITIONS "${defs}")
endfunction()

# VPC's $Create/UsePrecompiledHeader. Files built without it get SKIP_PRECOMPILE_HEADERS.
function(se_target_precompile_header target header)
  if (NOT SE_USE_PCH)
    return()
  endif()
  if (EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/${header}")
    set(pch "${CMAKE_CURRENT_SOURCE_DIR}/${header}")
  else()
    set(pch "\"${header}\"")
  endif()
  target_precompile_headers(${target} PRIVATE "$<$<COMPILE_LANGUAGE:CXX>:${pch}>")
endfunction()

# Copies prebuilt files (thirdparty dlls etc) somewhere after a target links.
#   se_copy_after_build(<target> DESTINATION <dir> FILES <files...>)
function(se_copy_after_build target)
  cmake_parse_arguments(PARSE_ARGV 1 ARG "" "DESTINATION" "FILES")
  foreach (file IN LISTS ARG_FILES)
    add_custom_command(TARGET ${target} POST_BUILD
      COMMAND ${CMAKE_COMMAND} -E make_directory "${ARG_DESTINATION}"
      COMMAND ${CMAKE_COMMAND} -E copy_if_different "${file}" "${ARG_DESTINATION}"
      VERBATIM)
  endforeach()
endfunction()

## Projects and groups, see SourceEngineProjects.cmake

# se_register_project(<target> DIR <dir> PLATFORMS <WIN|LINUX|MAC...> [VPC_NAME <name>] [GAME <game>]
#                     [DEPENDS <targets...>])
function(se_register_project target)
  cmake_parse_arguments(PARSE_ARGV 1 ARG "" "DIR;VPC_NAME;GAME" "PLATFORMS;DEPENDS")
  if (NOT ARG_VPC_NAME)
    set(ARG_VPC_NAME ${target})
  endif()
  set_property(GLOBAL APPEND PROPERTY SE_ALL_PROJECTS ${target})
  set_property(GLOBAL PROPERTY SE_PROJECT_${target}_DIR "${ARG_DIR}")
  set_property(GLOBAL PROPERTY SE_PROJECT_${target}_PLATFORMS "${ARG_PLATFORMS}")
  set_property(GLOBAL PROPERTY SE_PROJECT_${target}_DEPENDS "${ARG_DEPENDS}")
  set_property(GLOBAL PROPERTY SE_PROJECT_${target}_GAME "${ARG_GAME}")
  set_property(GLOBAL APPEND PROPERTY SE_VPC_NAME_${ARG_VPC_NAME} ${target})
endfunction()

# $Group from vpc_scripts/groups.vgc
function(se_define_group group)
  set_property(GLOBAL PROPERTY SE_GROUP_${group} "${ARGN}")
  set_property(GLOBAL APPEND PROPERTY SE_ALL_GROUPS ${group})
endfunction()

# Turns SE_GROUPS / SE_PROJECTS / SE_GAMES into targets, pulls in whatever they link against
# and adds their directories.
macro(se_add_enabled_projects)
  _se_resolve_enabled_projects(_se_enabled _se_dirs)
  foreach (_se_t IN LISTS _se_enabled)
    set(SE_PROJECT_${_se_t}_ENABLED ON)
  endforeach()
  foreach (_se_dir IN LISTS _se_dirs)
    # short build dirs, object paths get long
    string(REGEX REPLACE "^cmake/projects/" "" _se_bin_dir "${_se_dir}")
    add_subdirectory(${SE_ROOT_DIR}/${_se_dir} ${SE_BINARY_DIR}/${_se_bin_dir})
  endforeach()
  # newdat has to be linked before other exes run it after linking
  if (TARGET newdat)
    get_property(_se_newdat_users GLOBAL PROPERTY SE_NEWDAT_USERS)
    foreach (_se_t IN LISTS _se_newdat_users)
      add_dependencies(${_se_t} newdat)
    endforeach()
  endif()
endmacro()

function(_se_resolve_enabled_projects out_targets out_dirs)
  get_property(known_groups GLOBAL PROPERTY SE_ALL_GROUPS)
  get_property(all GLOBAL PROPERTY SE_ALL_PROJECTS)
  set(wanted "")
  foreach (group IN LISTS SE_GROUPS)
    if (NOT group IN_LIST known_groups)
      message(FATAL_ERROR "[projects]: Unknown group '${group}'. Known groups: ${known_groups}.")
    endif()
    get_property(members GLOBAL PROPERTY SE_GROUP_${group})
    list(APPEND wanted ${members})
  endforeach()
  list(APPEND wanted ${SE_PROJECTS})

  # game projects turn into one target per game
  set(queue "")
  foreach (name IN LISTS wanted)
    get_property(targets GLOBAL PROPERTY SE_VPC_NAME_${name})
    if (NOT targets AND name IN_LIST all)
      set(targets ${name})
    endif()
    if (NOT targets)
      message(VERBOSE "[projects]: '${name}' has no CMake project, skipping.")
    endif()
    foreach (t IN LISTS targets)
      get_property(game GLOBAL PROPERTY SE_PROJECT_${t}_GAME)
      if (game AND NOT game IN_LIST SE_GAMES)
        continue()
      endif()
      list(APPEND queue ${t})
    endforeach()
  endforeach()

  set(enabled "")
  while (queue)
    list(POP_FRONT queue t)
    if (t IN_LIST enabled)
      continue()
    endif()
    get_property(platforms GLOBAL PROPERTY SE_PROJECT_${t}_PLATFORMS)
    if (NOT SE_PLATFORM IN_LIST platforms)
      message(VERBOSE "[projects]: '${t}' isnt built on ${SE_PLATFORM}, skipping.")
      continue()
    endif()
    list(APPEND enabled ${t})
    get_property(deps GLOBAL PROPERTY SE_PROJECT_${t}_DEPENDS)
    list(APPEND queue ${deps})
  endwhile()

  # registry order
  set(targets "")
  set(dirs "")
  foreach (t IN LISTS all)
    if (t IN_LIST enabled)
      list(APPEND targets ${t})
      get_property(dir GLOBAL PROPERTY SE_PROJECT_${t}_DIR)
      list(APPEND dirs ${dir})
    endif()
  endforeach()
  list(REMOVE_DUPLICATES dirs)
  list(LENGTH targets count)
  message(STATUS "[projects]: ${count} projects for groups '${SE_GROUPS}', games '${SE_GAMES}'.")
  set(${out_targets} ${targets} PARENT_SCOPE)
  set(${out_dirs} ${dirs} PARENT_SCOPE)
endfunction()
