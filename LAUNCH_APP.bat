@echo off
echo ============================================
echo  StudyMate AI - Complete Launch
echo ============================================
echo.

REM Navigate to the correct directory
cd /d "%~dp0"

echo [1/3] Checking backend server...
echo.

REM Check if server is running by testing the API
curl -s http://localhost:5000/api/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Backend server is already running!
    echo.
) else (
    echo ⚠️  Backend server not detected.
    echo Starting backend server...
    echo.
    start "StudyMate Backend" cmd /k "npm run dev"
    echo Waiting for server to start...
    timeout /t 5 /nobreak >nul
    echo.
)

echo [2/3] Checking files...
if exist "login.html" (
    echo ✅ Frontend files found!
) else (
    echo ❌ ERROR: Frontend files not found!
    echo Make sure you're in the correct directory.
    pause
    exit
)
echo.

echo [3/3] Opening application...
echo.

REM Open login page in default browser
start login.html

echo.
echo ============================================
echo  StudyMate AI is now running!
echo ============================================
echo.
echo 📱 Frontend: Login page opened in browser
echo 🔧 Backend: Running on http://localhost:5000
echo.
echo Application Flow:
echo  1️⃣  Register new account (or use existing)
echo  2️⃣  Login with credentials
echo  3️⃣  Access main dashboard
echo.
echo To stop the backend server:
echo  - Go to the backend terminal window
echo  - Press Ctrl+C
echo.

pause
