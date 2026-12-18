@echo off
setlocal

set "SRC=%~dp0"
if defined COPILOT_HOME (set "DEST=%COPILOT_HOME%") else (set "DEST=%USERPROFILE%\.copilot")

if not exist "%DEST%\agents" mkdir "%DEST%\agents"
if not exist "%DEST%\skills" mkdir "%DEST%\skills"

copy /Y "%SRC%agents\*.agent.md" "%DEST%\agents\" >nul
if errorlevel 1 goto :fail

for /D %%S in ("%SRC%skills\*") do (
  if exist "%DEST%\skills\%%~nxS" rmdir /S /Q "%DEST%\skills\%%~nxS"
  xcopy "%%S" "%DEST%\skills\%%~nxS\" /E /I /Y /Q >nul
  if errorlevel 1 goto :fail
)

echo Instalado em %DEST%
exit /b 0

:fail
echo Falha na instalacao
exit /b 1
