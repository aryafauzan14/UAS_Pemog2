@echo off
echo ========================================
echo   DRILLMASTER PRO - SETUP SCRIPT
echo ========================================
echo.

REM Set warna teks
color 0A

REM Check Flutter installation
echo [1/6] Checking Flutter installation...
where flutter >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Flutter not found! Please install Flutter first.
    pause
    exit /b 1
)
echo ✅ Flutter found

REM Check Firebase CLI
echo [2/6] Checking Firebase CLI...
where firebase >nul 2>nul
if %errorlevel% neq 0 (
    echo ⚠ Firebase CLI not found. Installing...
    npm install -g firebase-tools
) else (
    echo ✅ Firebase CLI found
)

REM Clean project
echo [3/6] Cleaning project...
flutter clean
echo ✅ Project cleaned

REM Install packages
echo [4/6] Installing packages...
flutter pub add firebase_core firebase_auth cloud_firestore provider flutter_animate http
echo ✅ Packages installed

REM Get packages
echo [5/6] Getting dependencies...
flutter pub get
echo ✅ Dependencies fetched

REM Create necessary directories
echo [6/6] Creating directories...
if not exist "assets\images" mkdir "assets\images"
if not exist "web" mkdir "web"
echo ✅ Directories created

echo.
echo ========================================
echo   SETUP COMPLETE!
echo ========================================
echo.
echo Next steps:
echo 1. Create Firebase project at: https://console.firebase.google.com/
echo 2. Name: drillmaster-pro
echo 3. Enable Firestore Database and Authentication
echo 4. Register Web app and copy config
echo.
echo To run the app:
echo   flutter run -d chrome
echo.
pause