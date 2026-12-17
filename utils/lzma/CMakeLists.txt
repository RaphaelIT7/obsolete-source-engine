# Converted from utils/lzma/lzma.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(lzma )

target_sources(lzma PRIVATE
  ${SE_ROOT_DIR}/thirdparty/7zip/C/CpuArch.c
  ${SE_ROOT_DIR}/thirdparty/7zip/C/LzFind.c
  ${SE_ROOT_DIR}/thirdparty/7zip/C/LzFindMt.c
  ${SE_ROOT_DIR}/thirdparty/7zip/C/LzFindOpt.c
  ${SE_ROOT_DIR}/thirdparty/7zip/C/LzmaDec.c
  ${SE_ROOT_DIR}/thirdparty/7zip/C/LzmaEnc.c
  ${SE_ROOT_DIR}/thirdparty/7zip/C/Threads.c
  lzma.cpp
  ${SE_ROOT_DIR}/thirdparty/7zip/C/7zTypes.h
  ${SE_ROOT_DIR}/thirdparty/7zip/C/CpuArch.h
  ${SE_ROOT_DIR}/thirdparty/7zip/C/LzFind.h
  ${SE_ROOT_DIR}/thirdparty/7zip/C/LzFindMt.h
  ${SE_ROOT_DIR}/thirdparty/7zip/C/LzHash.h
  ${SE_ROOT_DIR}/thirdparty/7zip/C/LzmaDec.h
  ${SE_ROOT_DIR}/thirdparty/7zip/C/LzmaEnc.h
  ${SE_ROOT_DIR}/thirdparty/7zip/C/Threads.h
)

if (SE_OS_WIN)
  target_sources(lzma PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

target_compile_definitions(lzma PRIVATE
  _NO_EXCEPTIONS
  _LZMA_PROB32
  _7ZIP_ST
)

if (SE_OS_MACOS)
  target_compile_options(lzma PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()
