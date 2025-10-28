@echo off
REM Windows build helper - compiles .java files under WEB-INF\classes
set SRC_DIR=WEB-INF\classes
set CLASS_DIR=WEB-INF\classes
dir /b /s %SRC_DIR%\*.java > sources.txt
if %ERRORLEVEL% neq 0 (
  echo No Java sources found.
  goto :eof
)
javac -d %CLASS_DIR% @sources.txt
if %ERRORLEVEL% equ 0 (
  echo Compilation finished.
) else (
  echo Compilation failed.
)
del sources.txt
