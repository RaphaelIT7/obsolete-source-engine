# Converted from breakpad/breakpad.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(breakpad )

target_sources(breakpad PRIVATE
  ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/linux/handler/exception_handler.h
  ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/linux/handler/minidump_descriptor.h
  ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/mac/handler/exception_handler.h
  ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/windows/handler/exception_handler.h
  ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/windows/sender/crash_report_sender.h
)

if (SE_OS_LINUX)
  target_sources(breakpad PRIVATE
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/linux/crash_generation/crash_generation_client.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/linux/crash_generation/crash_generation_server.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/linux/dump_writer_common/thread_info.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/linux/dump_writer_common/ucontext_reader.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/linux/handler/exception_handler.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/linux/handler/minidump_descriptor.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/linux/log/log.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/linux/microdump_writer/microdump_writer.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/linux/minidump_writer/linux_core_dumper.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/linux/minidump_writer/linux_dumper.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/linux/minidump_writer/linux_ptrace_dumper.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/linux/minidump_writer/minidump_writer.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/linux/minidump_writer/pe_file.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/minidump_file_writer.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/common/convert_UTF.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/common/linux/breakpad_getcontext.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/common/linux/elf_core_dump.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/common/linux/elfutils.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/common/linux/file_id.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/common/linux/guid_creator.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/common/linux/linux_libc_support.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/common/linux/memory_mapped_file.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/common/linux/safe_readlink.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/common/linux/scoped_tmpfile.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/common/md5.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/common/string_conversion.cc
  )
endif()

if (SE_OS_WIN)
  target_sources(breakpad PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/windows/crash_generation/client_info.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/windows/crash_generation/crash_generation_client.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/windows/crash_generation/crash_generation_server.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/windows/crash_generation/minidump_generator.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/windows/handler/exception_handler.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/client/windows/sender/crash_report_sender.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/common/windows/guid_string.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/common/windows/http_upload.cc
    ${SE_ROOT_DIR}/thirdparty/breakpad/src/common/windows/string_utils.cc
  )
endif()

target_include_directories(breakpad PRIVATE
  ${SE_ROOT_DIR}/thirdparty/breakpad/src
)

if (SE_OS_LINUX)
  target_compile_definitions(breakpad PRIVATE
    HAVE_A_OUT_H
    BPLOG_MINIMUM_SEVERITY=SEVERITY_ERROR
  )
endif()

if (SE_OS_MACOS)
  target_compile_options(breakpad PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(breakpad PRIVATE UNICODE _UNICODE)
  se_remove_compile_definitions(breakpad _MBCS)
  set_target_properties(breakpad PROPERTIES CXX_STANDARD 20)
endif()
