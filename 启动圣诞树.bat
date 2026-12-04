@echo off
rem ============================================================
rem  Christmas Tree Link - launcher
rem  Opens index.html as a standalone app window (no address bar)
rem ============================================================
setlocal
set "DIR=%~dp0"
set "HTML=%DIR%index.html"
set "URL=file:///%HTML:\=/%"

if not exist "%HTML%" (
  echo [ERROR] index.html not found next to this script.
  echo Please keep all files in the same folder.
  pause
  exit /b 1
)

if "%LOCALAPPDATA%"=="" set "LOCALAPPDATA=%USERPROFILE%\AppData\Local"
set "PROFILE=%LOCALAPPDATA%\XmasTreeLink"

rem --- Edge (preferred: preinstalled on Windows 10/11) ---
set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" set "EDGE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if exist "%EDGE%" (
  start "" "%EDGE%" --app="%URL%" --window-size=1200,840 --user-data-dir="%PROFILE%" --no-first-run --no-default-browser-check
  exit /b 0
)

rem --- Chrome ---
set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe"
if exist "%CHROME%" (
  start "" "%CHROME%" --app="%URL%" --window-size=1200,840 --user-data-dir="%PROFILE%-chrome" --no-first-run --no-default-browser-check
  exit /b 0
)

rem --- Fallback: default browser ---
echo Edge / Chrome not found, opening with the default browser...
start "" "%HTML%"
exit /b 0
