@echo off
echo ============================================
echo  Opening StudyMate AI Login Page
echo ============================================
echo.

REM Navigate to the correct directory
cd /d "%~dp0"

echo Opening login.html in your default browser...
echo.

REM Open login.html in default browser
start login.html

echo.
echo Login page should open in your browser!
echo.
echo Flow:
echo 1. Login page (current) or Register (click Sign up for free)
echo 2. After registration - redirects to Login page
echo 3. After login - redirects to Dashboard (index.html)
echo.
echo Make sure your backend server is running on port 5000!
echo If not, run START_SERVER.bat first.
echo.

pause
