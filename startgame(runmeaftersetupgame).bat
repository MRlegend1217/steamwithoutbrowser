@echo off
set "STEAM_PATH=%USERPROFILE%\Documents\Steam\Steam.exe"
echo Launching Steam (Bypassing Admin)...
echo NOTE: If prompted to install 'Steam Service', click CANCEL or IGNORE.
set __COMPAT_LAYER=RunAsInvoker
start "" "%STEAM_PATH%" -noverifyfiles