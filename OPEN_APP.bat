@echo off
echo ============================================
echo  Opening StudyMate AI Application
echo ============================================
echo.

REM Navigate to the correct directory
cd /d "%~dp0"

echo Opening registration page in your default browser...
echo.

REM Open the registration page
start register.html

echo.
echo If the page doesn't open, manually open:
echo register.html (to create account)
echo OR
echo login.html (if you already have an account)
echo OR
echo index.html (main dashboard)
echo.
pause
