# Converted from bitmap/bitmap.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(bitmap )

target_sources(bitmap PRIVATE
  bitmap.cpp
  colorconversion.cpp
  float_bm.cpp
  float_bm2.cpp
  float_bm3.cpp
  float_bm_bilateral_filter.cpp
  float_cube.cpp
  ImageByteSwap.cpp
  imageformat.cpp
  psd.cpp
  resample.cpp
  tgaloader.cpp
  tgawriter.cpp
  ${SE_ROOT_DIR}/public/bitmap/bitmap.h
  ${SE_ROOT_DIR}/public/bitmap/float_bm.h
  ${SE_ROOT_DIR}/public/bitmap/imageformat.h
  ${SE_ROOT_DIR}/public/bitmap/psd.h
  ${SE_ROOT_DIR}/public/bitmap/tgaloader.h
  ${SE_ROOT_DIR}/public/bitmap/tgawriter.h
  ${SE_ROOT_DIR}/thirdparty/stb/stb_dxt.h
)

if (SE_OS_WIN)
  target_sources(bitmap PRIVATE
    float_bm4.cpp
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  )
endif()

target_compile_definitions(bitmap PRIVATE
  NO_NVTC
  NO_ATI_COMPRESS
)
target_include_directories(bitmap PRIVATE
  ${SE_ROOT_DIR}/thirdparty/stb
)

if (SE_OS_MACOS)
  target_compile_options(bitmap PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()
