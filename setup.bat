@echo off
echo ========================================
echo StudyMate AI - Setup Script
echo ========================================
echo.

echo [1/4] Checking Node.js installation...
node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js is not installed!
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)
echo ✓ Node.js is installed
echo.

echo [2/4] Installing dependencies...
call npm install
if errorlevel 1 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)
echo ✓ Dependencies installed successfully
echo.

echo [3/4] Checking .env file...
if not exist .env (
    echo WARNING: .env file not found!
    echo Copying .env.example to .env...
    copy .env.example .env
    echo.
    echo ⚠️  IMPORTANT: Please edit .env file with your configuration:
    echo    - Add your MongoDB connection string
    echo    - Add your Gemini API key
    echo    - Change JWT_SECRET to a random string
    echo.
    pause
) else (
    echo ✓ .env file exists
)
echo.

echo [4/4] Setup complete!
echo.
echo ========================================
echo Next Steps:
echo ========================================
echo 1. Start MongoDB (if using local):
echo    Windows: net start MongoDB
echo.
echo 2. Edit .env file with your configuration
echo.
echo 3. Start the server:
echo    npm run dev
echo.
echo 4. Open register.html in your browser
echo.
echo See QUICK_START.md for detailed instructions
echo ========================================
echo.
pause
