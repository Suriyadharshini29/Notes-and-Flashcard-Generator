@echo off
echo ============================================
echo  StudyMate AI - Server Restart
echo ============================================
echo.

REM Navigate to correct directory
cd /d "%~dp0"

echo Stopping any running Node processes...
taskkill /F /IM node.exe 2>nul
timeout /t 2 /nobreak >nul

echo.
echo Starting server with updated code...
echo.
echo Server URL: http://localhost:5000
echo API Test Page: test-api.html
echo.
echo Press Ctrl+C to stop the server
echo.

call npm run dev

pause
