# Writes <exe>.md5 like the VPC post build step. Skipped when newdat isnt built yet.
#   cmake -DNEWDAT=<newdat.exe> -DFILE=<exe> -P RunNewdat.cmake

if (EXISTS "${NEWDAT}")
  execute_process(COMMAND "${NEWDAT}" "${FILE}" RESULT_VARIABLE result)
  if (NOT result EQUAL 0)
    message(FATAL_ERROR "newdat failed for ${FILE}")
  endif()
endif()
