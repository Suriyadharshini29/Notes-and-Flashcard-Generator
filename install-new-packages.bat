@echo off
echo ============================================
echo  Installing New File Upload Packages
echo ============================================
echo.

cd /d "%~dp0"

echo Installing officeparser and mammoth...
call npm install officeparser mammoth

echo.
echo ============================================
echo  Installation Complete!
echo ============================================
echo.
echo Now you can run: npm run dev
echo.
pause
