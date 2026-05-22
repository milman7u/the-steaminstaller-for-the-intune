@echo off
setlocal

:: ============================================================
::  milman7u's Steam Installer
:: ============================================================

echo.
echo  ================================================
echo   Welcome to milman7u's Steam Installer!
echo  ================================================
echo.

set "STEAM_URL=https://cdn.akamai.steamstatic.com/client/installer/SteamSetup.exe"
set "SAVE_PATH=%TEMP%\SteamSetup.exe"
set "INSTALL_DIR=%LOCALAPPDATA%\Steam"

mkdir "%INSTALL_DIR%" 2>nul

echo [1/2] Downloading Steam...
powershell -NoProfile -Command "& { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; $client = New-Object Net.WebClient; Register-ObjectEvent -InputObject $client -EventName DownloadProgressChanged -Action { Write-Progress -Activity 'Downloading Steam' -Status \"$($EventArgs.ProgressPercentage)%% complete\" -PercentComplete $EventArgs.ProgressPercentage } | Out-Null; $client.DownloadFileAsync('%STEAM_URL%', '%SAVE_PATH%'); while ($client.IsBusy) { Start-Sleep -Milliseconds 500 }; Write-Progress -Activity 'Downloading Steam' -Completed }"

if not exist "%SAVE_PATH%" (
    echo ERROR: Download failed. Check your internet connection.
    pause
    exit /b 1
)
echo     Done.

echo [2/2] Installing Steam to: %INSTALL_DIR%
set __COMPAT_LAYER=RunAsInvoker
start /wait "" "%SAVE_PATH%" /S /D=%INSTALL_DIR%

del /f /q "%SAVE_PATH%" 2>nul

if exist "%INSTALL_DIR%\Steam.exe" (
    echo.
    echo  ================================================
    echo   Success! Steam installed by milman7u's installer
    echo   Launching Steam now...
    echo  ================================================
    start "" "%INSTALL_DIR%\Steam.exe"
) else (
    echo Something went wrong - Steam.exe not found.
)

pause
endlocal
