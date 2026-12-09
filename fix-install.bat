@echo off
echo ============================================
echo  Installing Missing Packages
echo ============================================
echo.

cd /d "%~dp0"

echo Installing officeparser and mammoth...
echo.
call npm install officeparser@4.1.1 mammoth@1.6.0

echo.
echo ============================================
echo  Installation Complete!
echo ============================================
echo.
echo Now run: npm run dev
echo.
pause
