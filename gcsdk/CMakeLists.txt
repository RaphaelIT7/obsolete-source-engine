# Converted from gcsdk/gcsdk_game.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(gcsdk )

target_sources(gcsdk PRIVATE
  ${SE_ROOT_DIR}/common/debug_lib_check.cpp
  gcclient.cpp
  gcclient_sharedobjectcache.cpp
  gcconstants.cpp
  gclogger.cpp
  gcmsg.cpp
  generated_proto/gcsdk_gcmessages.pb.cc
  generated_proto/gcsystemmsgs.pb.cc
  job.cpp
  jobmgr.cpp
  jobtime.cpp
  messagelist.cpp
  msgprotobuf.cpp
  netpacket.cpp
  netpacketpool.cpp
  protobufsharedobject.cpp
  sharedobject.cpp
  sharedobjectcache.cpp
  stdafx.cpp
  steamextra/misc.cpp
  steamextra/rtime.cpp
  steamextra/steamid.cpp
  steamextra/tier1/hashglobals.cpp
  steamextra/tier1/tsmempool.cpp
  steamextra/tier1/tsmultimempool.cpp
  webapi_response.cpp
  workthreadpool.cpp
  ${SE_ROOT_DIR}/thirdparty/JSON_parser/JSON_parser.c
  generated_proto/gcsdk_gcmessages.pb.h
  generated_proto/gcsystemmsgs.pb.h
  generated_proto/steammessages.pb.h
  stdafx.h
  steamextra/clientenums.h
  steamextra/gamecoordinator/igamecoordinator.h
  steamextra/gamecoordinator/igamecoordinatorhost.h
  steamextra/gamecoordinator/igcsqlquery.h
  steamextra/gamecoordinator/igcsqlresultsetlist.h
  steamextra/misc.h
  steamextra/rtime.h
  steamextra/tier0/t0constants.h
  steamextra/tier1/pearsonshash.h
  steamextra/tier1/tsmempool.h
  steamextra/tier1/tsmultimempool.h
  ${SE_ROOT_DIR}/public/gcsdk/enumutils.h
  ${SE_ROOT_DIR}/public/gcsdk/gcclient.h
  ${SE_ROOT_DIR}/public/gcsdk/gcclient_sharedobjectcache.h
  ${SE_ROOT_DIR}/public/gcsdk/gcclientjob.h
  ${SE_ROOT_DIR}/public/gcsdk/gcclientsdk.h
  ${SE_ROOT_DIR}/public/gcsdk/gcconstants.h
  ${SE_ROOT_DIR}/public/gcsdk/gclogger.h
  ${SE_ROOT_DIR}/public/gcsdk/gcmsg.h
  ${SE_ROOT_DIR}/public/gcsdk/gcschema.h
  ${SE_ROOT_DIR}/public/gcsdk/gcsdk.h
  ${SE_ROOT_DIR}/public/gcsdk/gcsession.h
  ${SE_ROOT_DIR}/public/gcsdk/gcsystemmsgs.h
  ${SE_ROOT_DIR}/public/gcsdk/job.h
  ${SE_ROOT_DIR}/public/gcsdk/jobmgr.h
  ${SE_ROOT_DIR}/public/gcsdk/jobtime.h
  ${SE_ROOT_DIR}/public/gcsdk/messagelist.h
  ${SE_ROOT_DIR}/public/gcsdk/msgbase.h
  ${SE_ROOT_DIR}/public/gcsdk/msgprotobuf.h
  ${SE_ROOT_DIR}/public/gcsdk/netpacket.h
  ${SE_ROOT_DIR}/public/gcsdk/netpacketpool.h
  ${SE_ROOT_DIR}/public/gcsdk/protobufsharedobject.h
  ${SE_ROOT_DIR}/public/gcsdk/refcount.h
  ${SE_ROOT_DIR}/public/gcsdk/sharedobject.h
  ${SE_ROOT_DIR}/public/gcsdk/sharedobjectcache.h
  ${SE_ROOT_DIR}/public/gcsdk/workthreadpool.h
  ${SE_ROOT_DIR}/public/steam/isteamgamecoordinator.h
)

if (NOT SE_OS_MACOS)
  target_sources(gcsdk PRIVATE
    generated_proto/steammessages.pb.cc
  )
endif()

if (SE_OS_MACOS)
  target_sources(gcsdk PRIVATE
    gcsdk_gcmessages.proto
    gcsystemmsgs.proto
    steammessages.proto
  )
endif()

target_compile_definitions(gcsdk PRIVATE
  TF
  HAVE_LONG_LONG=1
)
target_include_directories(gcsdk PRIVATE
  generated_proto
  ${SE_ROOT_DIR}/thirdparty/protobuf/src
  steamextra
  ${SE_ROOT_DIR}
  ${SE_ROOT_DIR}/public/gcsdk
  ${SE_ROOT_DIR}/thirdparty/JSON_parser
  ${CMAKE_CURRENT_SOURCE_DIR}
)

if (SE_OS_MACOS)
  target_compile_options(gcsdk PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
endif()

if (SE_OS_WIN)
  target_compile_definitions(gcsdk PRIVATE
    _SILENCE_CXX17_ITERATOR_BASE_CLASS_DEPRECATION_WARNING=1
  )
endif()

if (SE_OS_WIN)
  set_source_files_properties(generated_proto/gcsdk_gcmessages.pb.cc
    TARGET_DIRECTORY gcsdk
    PROPERTIES COMPILE_OPTIONS /wd4125
  )
endif()

if (SE_OS_WIN)
  set_source_files_properties(generated_proto/gcsystemmsgs.pb.cc
    TARGET_DIRECTORY gcsdk
    PROPERTIES COMPILE_OPTIONS /wd4125
  )
endif()

if (SE_OS_WIN)
  set_source_files_properties(generated_proto/steammessages.pb.cc
    TARGET_DIRECTORY gcsdk
    PROPERTIES COMPILE_OPTIONS /wd4125
  )
endif()


# .proto -> generated_proto/*.pb.{cc,h}, VPC custom build step
foreach (proto gcsdk_gcmessages gcsystemmsgs steammessages)
  add_custom_command(
    OUTPUT ${CMAKE_CURRENT_SOURCE_DIR}/generated_proto/${proto}.pb.cc
           ${CMAKE_CURRENT_SOURCE_DIR}/generated_proto/${proto}.pb.h
    COMMAND ${CMAKE_COMMAND} -E make_directory ${CMAKE_CURRENT_SOURCE_DIR}/generated_proto
    COMMAND ${SE_PROTOC}
            --proto_path=${SE_ROOT_DIR}/thirdparty/protobuf/src
            --proto_path=${CMAKE_CURRENT_SOURCE_DIR}
            --proto_path=${SE_ROOT_DIR}/game/shared
            --cpp_out=${CMAKE_CURRENT_SOURCE_DIR}/generated_proto
            ${CMAKE_CURRENT_SOURCE_DIR}/${proto}.proto
    DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/${proto}.proto
    VERBATIM)
endforeach()
