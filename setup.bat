@echo off
echo ==================================
echo 🐦 Bird Sort Solver - Quick Setup
echo ==================================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Node.js is not installed!
    echo Please install Node.js from: https://nodejs.org
    echo Then run this script again.
    pause
    exit /b 1
)

echo ✅ Node.js is installed
node --version
npm --version
echo.

REM Check if in correct directory
if not exist package.json (
    echo ❌ Error: package.json not found!
    echo Please run this script from the project root directory.
    pause
    exit /b 1
)

echo 📦 Installing dependencies...
echo This may take 2-3 minutes...
echo.

call npm install

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ✅ Dependencies installed successfully!
    echo.
    echo ==================================
    echo 🎉 Setup Complete!
    echo ==================================
    echo.
    echo Next steps:
    echo.
    echo 1. Test locally:
    echo    npm run dev
    echo    Then open http://localhost:5173
    echo.
    echo 2. Deploy to GitHub Pages:
    echo    npm run deploy
    echo.
    echo 3. Visit your live site:
    echo    https://kalanamak.github.io/MobileBirdSort/
    echo.
    echo 📚 For more help, see DEPLOYMENT.md
    echo.
) else (
    echo.
    echo ❌ Installation failed!
    echo Please check the error messages above.
)

pause
