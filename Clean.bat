@echo off
setlocal
title FURY FAMILY - FiveM Optimizer v2.1
color 0b

set "FIVEM_PATH=%localappdata%\FiveM\FiveM.app"

:MENU
cls
echo ========================================
echo   FURY FAMILY - FiveM Optimizer v2.1
echo   DEVELOPER: FURYxZAROGE
echo   COMMUNITY: FURY FAMILY
echo   DISCORD:   https://discord.gg/fyly
echo ========================================
echo.
echo   [1] Quick Clean (Recommended)
echo       - Cleans: logs, crashes, data\cache
echo       - Keeps your server files (NO re-download)
echo.
echo   [2] Deep Clean (For texture/map bugs only)
echo       - Also cleans: server-cache, server-cache-priv, nui-storage
echo       - WARNING: You will re-download server files on next join!
echo.
echo   [0] Exit
echo.
choice /c 120 /n /m "Select an option [1, 2, 0]: "
if errorlevel 3 exit /b 0
if errorlevel 2 goto :CONFIRM_DEEP
if errorlevel 1 goto :QUICK_CLEAN

:CONFIRM_DEEP
echo.
echo ========================================
echo [!] WARNING: DEEP CLEAN MODE
echo     This deletes cached server files (maps, cars, clothes).
echo     FiveM will re-download server files next time you join.
echo     Your game-storage and settings will stay safe.
echo ========================================
echo.
choice /c YN /n /m "Are you sure you want to run Deep Clean? [Y/N]: "
if errorlevel 2 goto :MENU
set "MODE=DEEP"
goto :RUN_CLEAN

:QUICK_CLEAN
set "MODE=QUICK"
goto :RUN_CLEAN

:RUN_CLEAN
echo.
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

if "%MODE%"=="QUICK" (
    echo [*] Running Quick Clean...
    echo [i] Protected: server files, game-storage, settings, and login data.
) else (
    echo [*] Running Deep Clean...
    echo [i] Protected: game-storage, settings, and login data.
)
echo.

call :CleanFolder "Logs" "%FIVEM_PATH%\logs"
call :CleanFolder "Crashes" "%FIVEM_PATH%\crashes"
call :CleanFolder "Cache Data" "%FIVEM_PATH%\data\cache"

if "%MODE%"=="DEEP" (
    call :CleanFolder "Server Cache" "%FIVEM_PATH%\data\server-cache"
    call :CleanFolder "Private Server Cache" "%FIVEM_PATH%\data\server-cache-priv"
    call :CleanFolder "NUI Storage" "%FIVEM_PATH%\data\nui-storage"
)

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
