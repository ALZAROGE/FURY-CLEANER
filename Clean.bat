@echo off
title FURY FAMILY - FiveM Optimizer
color 0b

:: --- ÍÞæÞ ÇáãØæÑ (CREDITS) ---
echo ========================================
echo   DEVELOPER: FURYxZAROGE
echo   COMMUNITY: FURY FAMILY
echo   DISCORD:   https://discord.gg/fyly
echo ========================================
echo.

:: ÅÛáÇÞ ÝÇíÝ Åã áÖãÇä äÌÇÍ ÇáÍÐÝ
taskkill /f /im FiveM.exe /t >nul 2>&1

:: ÊÍÏíÏ ÇáãÓÇÑ ÇáÊáÞÇÆí
set "FIVEM_PATH=%localappdata%\FiveM\FiveM.app"

echo [+] Deleting Logs...
if exist "%FIVEM_PATH%\logs" rd /s /q "%FIVEM_PATH%\logs"

echo [+] Deleting Crashes...
if exist "%FIVEM_PATH%\crashes" rd /s /q "%FIVEM_PATH%\crashes"

echo [+] Deleting Cache Data...
if exist "%FIVEM_PATH%\data\cache" rd /s /q "%FIVEM_PATH%\data\cache"

:: ÅÚÇÏÉ ÅäÔÇÁ ÇáãÌáÏÇÊ ÝÇÑÛÉ
mkdir "%FIVEM_PATH%\logs" >nul 2>&1

echo.
echo [DONE] Mission Accomplished by FURYxZAROGE.
pause