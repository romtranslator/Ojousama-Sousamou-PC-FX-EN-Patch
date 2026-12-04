@echo off
setlocal
cd /d "%~dp0"

echo Ojousama Sousamou Public Beta 1 (V287) Patcher
echo.

powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Apply Patch.ps1"
set "PATCH_RESULT=%ERRORLEVEL%"

echo.
if not "%PATCH_RESULT%"=="0" (
  echo Patching did not complete. Please read the message above.
) else (
  echo Patching completed successfully.
)
echo.
pause
exit /b %PATCH_RESULT%
