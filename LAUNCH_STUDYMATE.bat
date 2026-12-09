@echo off
title StudyMate AI - Quick Launcher
color 0B

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║              STUDYMATE AI - QUICK LAUNCHER                 ║
echo ╚════════════════════════════════════════════════════════════╝
echo.

REM Navigate to the correct directory
cd /d "%~dp0"

echo [1/3] Checking installation...
echo.

REM Check if node_modules exists
if not exist "node_modules\" (
    echo ⚠️  Packages not installed. Installing now...
    call npm install
    echo.
)

echo ✅ Installation OK
echo.

echo [2/3] Starting backend server...
echo.

REM Start the server in a new window
start "StudyMate AI Server" cmd /k "npm run dev"

echo ✅ Server starting in new window...
echo.
echo ⏳ Waiting 5 seconds for server to start...
timeout /t 5 /nobreak >nul

echo.
echo [3/3] Opening application in browser...
echo.

REM Open the registration page
start register.html

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║                   🎉 ALL DONE!                             ║
echo ╚════════════════════════════════════════════════════════════╝
echo.
echo ✅ Server is running (separate window)
echo ✅ Application opened in browser
echo.
echo 📝 To create account: Use the page that just opened
echo 🔐 To login: Open login.html
echo 📊 Dashboard: Open index.html
echo.
echo 🛑 To stop server: Close the "StudyMate AI Server" window
echo.
echo Press any key to close this launcher...
pause >nul
