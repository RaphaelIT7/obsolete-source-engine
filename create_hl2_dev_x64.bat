@ECHO OFF

REM RaphaelIT7: giving "rebuild" will only let vpc run again saving a lot of time when all you did was touch a .vpc file
IF /I ["%~1"]==["rebuild"] GOTO :CREATE_PROJECTS

CALL build_game_thirdparty.bat x64
IF ERRORLEVEL 1 (
  ECHO Building thirdparty x64 failed.
  EXIT /B 1
)

CALL build_vpc.bat
IF ERRORLEVEL 1 (
  ECHO Builidng VPC failed.
  EXIT /B 1
)

CALL generate_build_info.bat
IF ERRORLEVEL 1 (
  ECHO Generating build info failed.
  EXIT /B 1
)

:CREATE_PROJECTS
CALL create_game_projects.bat hl2 x64
IF ERRORLEVEL 1 (
  ECHO Generating Half-Life 2 x64 hl2.sln failed.
  EXIT /B 1
)
