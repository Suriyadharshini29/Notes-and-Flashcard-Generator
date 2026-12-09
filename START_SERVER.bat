@echo off
echo ============================================
echo  Starting StudyMate AI Server
echo ============================================
echo.

REM Navigate to the correct directory
cd /d "%~dp0"

echo Current directory: %CD%
echo.

REM Check if node_modules exists
if not exist "node_modules\" (
    echo node_modules not found. Installing packages...
    call npm install
    echo.
)

REM Check if .env exists
if not exist ".env" (
    echo .env file not found. Creating from template...
    copy .env.example .env
    echo.
    echo IMPORTANT: Please edit .env file with your configuration!
    echo.
    pause
)

echo Starting development server...
echo.
echo Server will start on: http://localhost:5000
echo Open index.html in your browser after server starts
echo.
echo Press Ctrl+C to stop the server
echo.

REM Start the server
call npm run dev

pause
