# Copyright (c) 2026 The Source Authors.  All rights reserved.
#
# Thirdparty libraries built as part of the CMake build. Everything else is still prebuilt by
# build_game_thirdparty.bat and linked by path, same as VPC.

include_guard(GLOBAL)

# celt and speex VS projects use /GL, lld-link cant read those objects
if (SE_OS_WIN)
  set(_celt_dir ${SE_ROOT_DIR}/thirdparty/celt)
  add_library(thirdparty_celt STATIC
    ${_celt_dir}/libcelt/bands.c
    ${_celt_dir}/libcelt/celt.c
    ${_celt_dir}/libcelt/cwrs.c
    ${_celt_dir}/libcelt/entcode.c
    ${_celt_dir}/libcelt/entdec.c
    ${_celt_dir}/libcelt/entenc.c
    ${_celt_dir}/libcelt/header.c
    ${_celt_dir}/libcelt/kiss_fft.c
    ${_celt_dir}/libcelt/laplace.c
    ${_celt_dir}/libcelt/mathops.c
    ${_celt_dir}/libcelt/mdct.c
    ${_celt_dir}/libcelt/modes.c
    ${_celt_dir}/libcelt/pitch.c
    ${_celt_dir}/libcelt/plc.c
    ${_celt_dir}/libcelt/quant_bands.c
    ${_celt_dir}/libcelt/rate.c
    ${_celt_dir}/libcelt/vq.c
  )
  target_include_directories(thirdparty_celt PRIVATE ${_celt_dir}/libcelt ${_celt_dir}/win32)
  target_compile_definitions(thirdparty_celt PRIVATE WIN32 _CRT_SECURE_NO_WARNINGS=1 _LIB HAVE_CONFIG_H
    $<IF:$<CONFIG:Debug>,_DEBUG,NDEBUG>)

  set(_speex_dir ${SE_ROOT_DIR}/thirdparty/speex)
  add_library(thirdparty_speex STATIC)
  foreach (src bits cb_search exc_10_16_table exc_10_32_table exc_20_32_table exc_5_256_table
               exc_5_64_table exc_8_128_table fftwrap filters gain_table gain_table_lbr hexc_10_32_table
               hexc_table high_lsp_tables kiss_fft kiss_fftr lpc lsp lsp_tables_nb ltp modes modes_wb
               nb_celp quant_lsp sb_celp smallft speex speex_callbacks speex_header stereo vbr vq window)
    target_sources(thirdparty_speex PRIVATE ${_speex_dir}/libspeex/${src}.c)
  endforeach()
  target_include_directories(thirdparty_speex PRIVATE ${_speex_dir}/include ${_speex_dir}/win32)
  target_compile_definitions(thirdparty_speex PRIVATE WIN32 _LIB HAVE_CONFIG_H
    $<IF:$<CONFIG:Debug>,_DEBUG,NDEBUG>)

  foreach (lib thirdparty_celt thirdparty_speex)
    target_compile_options(${lib} PRIVATE
      $<IF:$<CONFIG:Debug>,/Od,/O2>
      $<$<BOOL:${SE_CLANG_CL}>:-Wno-everything>
      $<$<BOOL:${SE_COMPILER_MSVC}>:/W0>)
    set_target_properties(${lib} PROPERTIES ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/lib")
  endforeach()
endif()
