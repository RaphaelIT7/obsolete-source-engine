cmake_minimum_required(VERSION 3.25 FATAL_ERROR)

set(SE_ROOT_DIR "${CMAKE_CURRENT_SOURCE_DIR}" CACHE INTERNAL
  "Directory root of the Obsoletium project.")

if (CMAKE_BINARY_DIR STREQUAL "${SE_ROOT_DIR}/out")
  set(SE_BUILD_INFO_ONLY_DEFAULT ON)
else()
  set(SE_BUILD_INFO_ONLY_DEFAULT OFF)
endif()
option(SE_BUILD_INFO_ONLY "Only generate version headers (VPC build)." ${SE_BUILD_INFO_ONLY_DEFAULT})

if (NOT SE_BUILD_INFO_ONLY)
  # VPC only has these two
  set(CMAKE_CONFIGURATION_TYPES "Debug;Release" CACHE STRING "" FORCE)
  if (NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Release CACHE STRING "" FORCE)
  endif()
endif()

## Package information.
set(PACKAGE_NAME   "Obsoletium")

find_package(Git)

if (NOT DEFINED PACKAGE_VERSION)
  if (NOT Git_FOUND)
    message(FATAL_ERROR "[common]: Unable to extract Git software version - no Git.")
  endif()

  message(STATUS "[common]: Extracting Git software version.")

  execute_process(
    COMMAND "${GIT_EXECUTABLE}" rev-list --count --branches HEAD
    WORKING_DIRECTORY ${SE_ROOT_DIR}
    OUTPUT_VARIABLE SE_GIT_VERSION
    OUTPUT_STRIP_TRAILING_WHITESPACE)

  set(PACKAGE_VER_PATCH 2)
  math(EXPR PACKAGE_VER_TWEAK ${SE_GIT_VERSION})
  message(STATUS
    "[common]: Build version from Git (patch.tweak): ${PACKAGE_VER_PATCH}.${PACKAGE_VER_TWEAK}.")

  set(PACKAGE_VER_MAJOR 1)
  set(PACKAGE_VER_MINOR 3)

  set(PACKAGE_VERSION
    "${PACKAGE_VER_MAJOR}.${PACKAGE_VER_MINOR}.${PACKAGE_VER_PATCH}.${PACKAGE_VER_TWEAK}")
endif()
set(PACKAGE_STRING     "${PACKAGE_NAME} ${PACKAGE_VERSION}")
set(PACKAGE_TARNAME    "${PACKAGE_NAME}-${PACKAGE_VERSION}")
set(PACKAGE_BUGREPORT  "https://github.com/Source-Authors/obsolete-source-engine/issues")

if (SE_BUILD_INFO_ONLY)
  set(SE_LANGUAGES CXX)
elseif (CMAKE_HOST_WIN32)
  set(SE_LANGUAGES C CXX RC)
else()
  set(SE_LANGUAGES C CXX)
endif()

project(${PACKAGE_NAME}
  VERSION ${PACKAGE_VER_MAJOR}.${PACKAGE_VER_MINOR}.${PACKAGE_VER_PATCH}.${PACKAGE_VER_TWEAK}
  DESCRIPTION "Obsoletium"
  LANGUAGES ${SE_LANGUAGES})

message(STATUS "[common]: CMake version: ${CMAKE_VERSION}.")
message(STATUS "[common]: ${PACKAGE_NAME} version: ${PACKAGE_VERSION}.")

set(SE_BINARY_DIR "${CMAKE_BINARY_DIR}" CACHE INTERNAL
  "Directory of the Obsoletium binaries output.")

if (CMAKE_SYSTEM_NAME STREQUAL "Darwin")
  set(SE_OS_MACOS ON)
else()
  set(SE_OS_MACOS OFF)
endif()

if (CMAKE_SYSTEM_NAME STREQUAL "Linux")
  set(SE_OS_LINUX ON)
else()
  set(SE_OS_LINUX OFF)
endif()

if (CMAKE_SYSTEM_NAME STREQUAL "Windows")
  set(SE_OS_WIN ON)
else()
  set(SE_OS_WIN OFF)
endif()

if (SE_OS_MACOS OR SE_OS_LINUX)
  set(SE_OS_POSIX ON)
else()
  set(SE_OS_POSIX OFF)
endif()

set(SE_PRODUCT_NAME "Obsoletium" CACHE STRING
  "Name of the Obsoletium product.")

if (CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  set(SE_COMPILER_CLANG ON)
else()
  set(SE_COMPILER_CLANG OFF)
endif()

if (CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
  set(SE_COMPILER_GCC ON)
else()
  set(SE_COMPILER_GCC OFF)
endif()

if (CMAKE_CXX_COMPILER_ID STREQUAL "MSVC")
  set(SE_COMPILER_MSVC ON)
else()
  set(SE_COMPILER_MSVC OFF)
endif()

if (Git_FOUND)
  message(STATUS
    "[common]: Git version ${GIT_VERSION_STRING} found at '${GIT_EXECUTABLE}'.")

  # Get the current working branch
  execute_process(
    COMMAND "${GIT_EXECUTABLE}" rev-parse --abbrev-ref HEAD
    WORKING_DIRECTORY ${SE_ROOT_DIR}
    OUTPUT_VARIABLE SE_GIT_BRANCH
    OUTPUT_STRIP_TRAILING_WHITESPACE)

  # Get the latest commit hash
  execute_process(
    COMMAND "${GIT_EXECUTABLE}" rev-parse HEAD
    WORKING_DIRECTORY ${SE_ROOT_DIR}
    OUTPUT_VARIABLE SE_GIT_COMMIT_HASH
    OUTPUT_STRIP_TRAILING_WHITESPACE)

  # Get the subject of the commit
  execute_process(
    COMMAND "${GIT_EXECUTABLE}" log -1 --format=%s
    WORKING_DIRECTORY "${SE_ROOT_DIR}"
    OUTPUT_VARIABLE SE_GIT_COMMIT_SUBJECT
    ERROR_QUIET OUTPUT_STRIP_TRAILING_WHITESPACE)

  message(STATUS
    "[common]: Git using branch '${SE_GIT_BRANCH}', "
    "commit ${SE_GIT_COMMIT_HASH} | ${SE_GIT_COMMIT_SUBJECT}.")
endif()

message(STATUS "[common]: ${PACKAGE_NAME} using CMake generator: ${CMAKE_GENERATOR}.")
message(STATUS "[common]: ${PACKAGE_NAME} cxx compiler: ${CMAKE_CXX_COMPILER} (${CMAKE_CXX_COMPILER_ID}).")
message(STATUS "[common]: ${PACKAGE_NAME} build type: ${CMAKE_BUILD_TYPE}.")

if (SE_OS_WIN)
  # Generate common product version info
  configure_file(
    ${SE_ROOT_DIR}/build/product_version_config.h.cmake.in
    ${SE_BINARY_DIR}/build/product_version_config.h
  )

  # Generate app version info
  configure_file(
    ${SE_ROOT_DIR}/build/app_version_config.h.cmake.in
    ${SE_BINARY_DIR}/build/app_version_config.h
  )

  # Generate visual styles manifest info
  configure_file(
    ${SE_ROOT_DIR}/build/win/manifests/enable-visual-styles.manifest.cmake.in
    ${SE_BINARY_DIR}/manifests/enable-visual-styles.manifest
  )
endif()

if (SE_BUILD_INFO_ONLY)
  return()
endif()

if (SE_OS_POSIX)
  # Select correct threading library.
  set(CMAKE_THREAD_PREFER_PTHREAD ON)
  set(THREADS_PREFER_PTHREAD_FLAG ON)
endif()
find_package(Threads REQUIRED)

if (SE_OS_WIN AND CMAKE_SIZEOF_VOID_P EQUAL 8 AND NOT CMAKE_SYSTEM_PROCESSOR MATCHES "ARM64")
  # vstdlib coroutines
  enable_language(ASM_MASM)
endif()

set(SE_GROUPS "game" CACHE STRING
  "VPC groups to build (vpc_scripts/groups.vgc), e.g. game;hammer;ShaderCompile;everything.")
set(SE_GAMES "hl2" CACHE STRING
  "Games to build client/server for: hl2;episodic;hl2mp;portal;lostcoast.")
set(SE_PROJECTS "" CACHE STRING
  "Extra VPC projects to build on top of SE_GROUPS.")

if (CMAKE_HOST_WIN32)
  set(SE_PROTOC "${SE_ROOT_DIR}/thirdparty/protobuf/vsprojects/x64/Release/protoc.exe" CACHE FILEPATH
    "protoc used for .proto files.")
else()
  find_program(SE_PROTOC protoc)
endif()

include(cmake/SourceEngine.cmake)
include(cmake/ThirdParty.cmake)
include(cmake/SourceEngineProjects.cmake)

se_add_enabled_projects()