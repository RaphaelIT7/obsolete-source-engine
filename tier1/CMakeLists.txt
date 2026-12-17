# Converted from tier1/tier1.vpc (VPC). Platforms: win, linux, mac.

se_add_static_library(tier1 )

target_sources(tier1 PRIVATE
  ${SE_ROOT_DIR}/thirdparty/7zip/C/LzmaDec.c
  bitbuf.cpp
  byteswap.cpp
  characterset.cpp
  checksum_crc.cpp
  checksum_md5.cpp
  checksum_sha1.cpp
  commandbuffer.cpp
  convar.cpp
  datamanager.cpp
  diff.cpp
  fileio.cpp
  generichash.cpp
  ilocalize.cpp
  interface.cpp
  KeyValues.cpp
  keyvaluesjson.cpp
  kvpacker.cpp
  lzmaDecoder.cpp
  lzss.cpp
  mempool.cpp
  memstack.cpp
  NetAdr.cpp
  rangecheckedvar.cpp
  reliabletimer.cpp
  sparsematrix.cpp
  splitstring.cpp
  stringpool.cpp
  strtools.cpp
  strtools_unicode.cpp
  tier1.cpp
  tokenreader.cpp
  undiff.cpp
  uniqueid.cpp
  utlbinaryblock.cpp
  utlbuffer.cpp
  utlbufferutil.cpp
  utlstring.cpp
  utlsymbol.cpp
  ${SE_ROOT_DIR}/common/xbox/xboxstubs.h
  ${SE_ROOT_DIR}/public/datamap.h
  ${SE_ROOT_DIR}/public/tier1/bitbuf.h
  ${SE_ROOT_DIR}/public/tier1/byteswap.h
  ${SE_ROOT_DIR}/public/tier1/callqueue.h
  ${SE_ROOT_DIR}/public/tier1/characterset.h
  ${SE_ROOT_DIR}/public/tier1/checksum_crc.h
  ${SE_ROOT_DIR}/public/tier1/checksum_md5.h
  ${SE_ROOT_DIR}/public/tier1/checksum_sha1.h
  ${SE_ROOT_DIR}/public/tier1/CommandBuffer.h
  ${SE_ROOT_DIR}/public/tier1/convar.h
  ${SE_ROOT_DIR}/public/tier1/datamanager.h
  ${SE_ROOT_DIR}/public/tier1/delegates.h
  ${SE_ROOT_DIR}/public/tier1/diff.h
  ${SE_ROOT_DIR}/public/tier1/fileio.h
  ${SE_ROOT_DIR}/public/tier1/fmtstr.h
  ${SE_ROOT_DIR}/public/tier1/functors.h
  ${SE_ROOT_DIR}/public/tier1/generichash.h
  ${SE_ROOT_DIR}/public/tier1/iconvar.h
  ${SE_ROOT_DIR}/public/tier1/ilocalize.h
  ${SE_ROOT_DIR}/public/tier1/interface.h
  ${SE_ROOT_DIR}/public/tier1/KeyValues.h
  ${SE_ROOT_DIR}/public/tier1/keyvaluesjson.h
  ${SE_ROOT_DIR}/public/tier1/kvpacker.h
  ${SE_ROOT_DIR}/public/tier1/lzmaDecoder.h
  ${SE_ROOT_DIR}/public/tier1/lzss.h
  ${SE_ROOT_DIR}/public/tier1/mempool.h
  ${SE_ROOT_DIR}/public/tier1/memstack.h
  ${SE_ROOT_DIR}/public/tier1/netadr.h
  ${SE_ROOT_DIR}/public/tier1/processor_detect.h
  ${SE_ROOT_DIR}/public/tier1/rangecheckedvar.h
  ${SE_ROOT_DIR}/public/tier1/refcount.h
  ${SE_ROOT_DIR}/public/tier1/smartptr.h
  ${SE_ROOT_DIR}/public/tier1/stringpool.h
  ${SE_ROOT_DIR}/public/tier1/strtools.h
  ${SE_ROOT_DIR}/public/tier1/tier1.h
  ${SE_ROOT_DIR}/public/tier1/tokenreader.h
  ${SE_ROOT_DIR}/public/tier1/uniqueid.h
  ${SE_ROOT_DIR}/public/tier1/utlbidirectionalset.h
  ${SE_ROOT_DIR}/public/tier1/utlbinaryblock.h
  ${SE_ROOT_DIR}/public/tier1/utlblockmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlbuffer.h
  ${SE_ROOT_DIR}/public/tier1/utlbufferutil.h
  ${SE_ROOT_DIR}/public/tier1/utlcommon.h
  ${SE_ROOT_DIR}/public/tier1/utldict.h
  ${SE_ROOT_DIR}/public/tier1/utlenvelope.h
  ${SE_ROOT_DIR}/public/tier1/utlfixedmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlhandletable.h
  ${SE_ROOT_DIR}/public/tier1/utlhash.h
  ${SE_ROOT_DIR}/public/tier1/utlhashtable.h
  ${SE_ROOT_DIR}/public/tier1/utllinkedlist.h
  ${SE_ROOT_DIR}/public/tier1/utlmap.h
  ${SE_ROOT_DIR}/public/tier1/utlmemory.h
  ${SE_ROOT_DIR}/public/tier1/utlmultilist.h
  ${SE_ROOT_DIR}/public/tier1/utlpriorityqueue.h
  ${SE_ROOT_DIR}/public/tier1/utlqueue.h
  ${SE_ROOT_DIR}/public/tier1/utlrbtree.h
  ${SE_ROOT_DIR}/public/tier1/UtlSortVector.h
  ${SE_ROOT_DIR}/public/tier1/utlstack.h
  ${SE_ROOT_DIR}/public/tier1/utlstring.h
  ${SE_ROOT_DIR}/public/tier1/UtlStringMap.h
  ${SE_ROOT_DIR}/public/tier1/utlsymbol.h
  ${SE_ROOT_DIR}/public/tier1/utlsymbollarge.h
  ${SE_ROOT_DIR}/public/tier1/utlvector.h
  ${SE_ROOT_DIR}/thirdparty/7zip/C/7zTypes.h
  ${SE_ROOT_DIR}/thirdparty/7zip/C/LzmaDec.h
)

if (SE_OS_LINUX)
  target_sources(tier1 PRIVATE
    pathmatch.cpp
    qsort_s.cpp
  )
endif()

if (SE_OS_POSIX)
  target_sources(tier1 PRIVATE
    processor_detect_linux.cpp
  )
endif()

if (SE_OS_WIN)
  target_sources(tier1 PRIVATE
    ${SE_ROOT_DIR}/common/debug_lib_check.cpp
    processor_detect.cpp
  )
endif()

target_compile_definitions(tier1 PRIVATE
  TIER1_STATIC_LIB
)

if (SE_OS_LINUX)
  target_link_libraries(tier1 PRIVATE
    ${SE_ROOT_DIR}/lib/public/linux64/uuid64.a
  )
endif()

if (SE_OS_MACOS)
  target_compile_options(tier1 PRIVATE
    -mcx16
    -fno-strict-aliasing
  )
  target_link_libraries(tier1 PRIVATE
    ${SE_ROOT_DIR}/lib/public/osx64/uuid.a
  )
endif()

if (SE_OS_WIN)
  target_link_libraries(tier1 PRIVATE
    Rpcrt4
  )
endif()
