@echo off
setlocal
title FURY FAMILY - FiveM Optimizer v2.0
color 0b

REM --- CREDITS ---
echo ========================================
echo   FURY FAMILY - FiveM Optimizer v2.0
echo   DEVELOPER: FURYxZAROGE
echo   COMMUNITY: FURY FAMILY
echo   DISCORD:   https://discord.gg/fyly
echo ========================================
echo.

REM --- CHECK FIVEM PATH ---
set "FIVEM_PATH=%localappdata%\FiveM\FiveM.app"

if not exist "%FIVEM_PATH%" (
    echo [!] FiveM folder not found at:
    echo     %FIVEM_PATH%
    echo.
    pause
    exit /b 1
)

REM --- CLOSE FIVEM PROCESSES IF RUNNING ---
tasklist /nh /fi "imagename eq FiveM*" 2>nul | find /i "FiveM" >nul
if %errorlevel%==0 (
    echo [*] Closing FiveM processes...
    taskkill /f /im FiveM.exe /t >nul 2>&1
    taskkill /f /im FiveM_* /t >nul 2>&1
    ping -n 3 127.0.0.1 >nul
) else (
    echo [*] FiveM is not running.
)
echo.

REM --- CLEAN SAFE CACHE & LOG FOLDERS ---
echo [*] Starting safe deep clean...
echo [i] Protected: game-storage, settings, and login data.
echo.

call :CleanFolder "Logs" "%FIVEM_PATH%\logs"
call :CleanFolder "Crashes" "%FIVEM_PATH%\crashes"
call :CleanFolder "Cache Data" "%FIVEM_PATH%\data\cache"
call :CleanFolder "Server Cache" "%FIVEM_PATH%\data\server-cache"
call :CleanFolder "Private Server Cache" "%FIVEM_PATH%\data\server-cache-priv"
call :CleanFolder "NUI Storage" "%FIVEM_PATH%\data\nui-storage"

REM --- RECREATE EMPTY LOGS FOLDER ---
if not exist "%FIVEM_PATH%\logs" mkdir "%FIVEM_PATH%\logs" >nul 2>&1

echo.
echo ========================================
echo [DONE] Mission Accomplished by FURYxZAROGE.
echo ========================================
pause
exit /b 0

:CleanFolder
set "LABEL=%~1"
set "TARGET=%~2"
if exist "%TARGET%" (
    echo [+] Cleaning %LABEL%...
    rd /s /q "%TARGET%" >nul 2>&1
    if exist "%TARGET%" (
        echo     [!] Warning: Some files in %LABEL% are still in use.
    ) else (
        echo     [OK] %LABEL% cleaned.
    )
) else (
    echo [-] %LABEL% - already clean.
)
goto :eof
