@echo off
setlocal

REM Change to the folder where this batch and the tools live
cd /d "%~dp0"

echo ============================
echo Step 1: Localization merger
echo ============================
"Localization Merger.exe"
if errorlevel 1 (
    echo Localization merger failed. Press any key to exit.
    pause >nul
    exit /b 1
)

echo.
echo ============================
echo Step 2: Mod bundler
echo ============================
"Mod Bundler.exe" "C:\kcd mod drop"
if errorlevel 1 (
    echo Mod bundler failed. Press any key to exit.
    pause >nul
    exit /b 1
)

echo.
echo All done. Press any key to exit.
pause >nul
endlocal
