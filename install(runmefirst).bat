@echo off
set "TARGET_DIR=%USERPROFILE%\Documents\Steam"
echo [1/2] Creating folder: %TARGET_DIR%
if not exist "%TARGET_DIR%" mkdir "%TARGET_DIR%"
echo [2/2] Downloading Steam...
powershell -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://steampowered.com' -OutFile 'SteamSetup.exe'"
echo Launching installer...
echo IMPORTANT: Click 'Browse' and set destination to: %TARGET_DIR%
set __COMPAT_LAYER=RunAsInvoker
start "" "SteamSetup.exe"