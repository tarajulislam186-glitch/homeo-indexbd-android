@echo off
setlocal
title Homeo Indexbd Android Setup
echo ==========================================
echo  HOME0 INDEXBD - ANDROID PROJECT SETUP
echo ==========================================
echo.
echo Checking Node.js...
where node >nul 2>nul
if errorlevel 1 (
  echo ERROR: Node.js is not installed or not in PATH.
  echo.
  echo Install the Windows LTS installer from:
  echo https://nodejs.org/en/download/
  echo During setup, keep the option to add Node.js to PATH enabled.
  echo After installation, CLOSE this window and open SETUP_ANDROID.bat again.
  echo.
  pause
  exit /b 1
)
echo Checking npm...
where npm >nul 2>nul
if errorlevel 1 (
  echo ERROR: npm was not found.
  echo Repair or reinstall Node.js LTS and ensure npm is selected.
  echo Then restart Windows Terminal and run this file again.
  echo.
  pause
  exit /b 1
)
echo.
node -v
npm -v
echo.
echo [1/4] Installing project packages...
call npm install
if errorlevel 1 goto failed
if not exist android (
  echo [2/4] Creating Android project...
  call npx cap add android
  if errorlevel 1 goto failed
) else (
  echo [2/4] Android project already exists.
)
echo [3/4] Syncing Android project...
call npx cap sync android
if errorlevel 1 goto failed
echo [4/4] Opening Android Studio...
call npx cap open android
if errorlevel 1 goto failed
echo.
echo Setup completed. In Android Studio, test on a phone first.
echo For Play Store, generate a signed Android App Bundle (AAB).
pause
exit /b 0
:failed
echo.
echo SETUP FAILED. Read the error shown above.
pause
exit /b 1
