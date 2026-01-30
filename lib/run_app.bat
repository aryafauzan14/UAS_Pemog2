@echo off
echo ========================================
echo   RUN DRILLMASTER PRO
echo ========================================
echo.

color 0E

:menu
cls
echo Please select platform:
echo.
echo [1] Run on Chrome (Web)
echo [2] Run on Android Emulator
echo [3] Run on Windows
echo [4] Build for Web (PWA)
echo [5] Exit
echo.
set /p choice="Enter choice (1-5): "

if "%choice%"=="1" goto chrome
if "%choice%"=="2" goto android
if "%choice%"=="3" goto windows
if "%choice%"=="4" goto build
if "%choice%"=="5" goto exit

echo Invalid choice!
timeout /t 2 >nul
goto menu

:chrome
echo 🚀 Running on Chrome...
flutter run -d chrome
pause
goto menu

:android
echo 🤖 Running on Android...
flutter run -d android
pause
goto menu

:windows
echo 🪟 Running on Windows...
flutter run -d windows
pause
goto menu

:build
echo 🏗 Building for Web (PWA)...
flutter build web --release
echo.
echo ✅ Build complete!
echo 📁 Files are in: build/web/
echo 🌐 To deploy: Upload build/web/ to Netlify
pause
goto menu

:exit
echo Goodbye!
timeout /t 1 >nul
exit