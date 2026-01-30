@echo off
echo ========================================
echo   FIXING PUBSPEC.YAML FOR DRILLMASTER PRO
echo ========================================
echo.

REM Change color to green
color 0A

echo 🔧 Step 1: Checking current pubspec.yaml...
if not exist pubspec.yaml (
    echo ❌ ERROR: pubspec.yaml not found!
    pause
    exit /b 1
)

echo 📄 Current pubspec.yaml content:
echo --------------------------------
type pubspec.yaml
echo --------------------------------
echo.

echo ⚠ Step 2: Creating backup...
copy pubspec.yaml pubspec.yaml.backup >nul
echo ✅ Backup created: pubspec.yaml.backup
echo.

echo 🛠 Step 3: Creating corrected pubspec.yaml...
(
echo name: drillmaster_pro
echo description: Aplikasi Jasa Pengeboran Profesional
echo publish_to: 'none'
echo version: 1.0.0+1
echo.
echo environment:
echo   sdk: '^>=3.0.0 ^<4.0.0'
echo.
echo dependencies:
echo   flutter:
echo     sdk: flutter
echo.
echo   firebase_core: ^^2.24.2
echo   firebase_auth: ^^4.16.0
echo   cloud_firestore: ^^4.15.2
echo.
echo   google_sign_in: ^^6.1.5
echo.
echo   flutter_animate: ^^5.0.0
echo.
echo   provider: ^^6.1.1
echo.
echo   http: ^^1.1.0
echo.
echo   cached_network_image: ^^3.3.0
echo.
echo   intl: ^^0.19.0
echo.
echo dev_dependencies:
echo   flutter_test:
echo     sdk: flutter
echo   flutter_lints: ^^3.0.0
echo.
echo flutter:
echo   uses-material-design: true
echo.
echo   assets:
echo     - assets/images/
) > pubspec.yaml

echo ✅ pubspec.yaml fixed successfully!
echo.

echo 📁 Step 4: Creating web directory...
if not exist "web" mkdir "web"
echo ✅ web/ directory created
echo.

echo 📄 Step 5: Creating web files...

REM Create simple index.html
(
echo ^<!DOCTYPE html^>
echo ^<html^>
echo ^<head^>
echo   ^<meta charset="UTF-8"^>
echo   ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
echo   ^<title^>DrillMaster Pro^</title^>
echo   ^<link rel="manifest" href="manifest.json"^>
echo ^</head^>
echo ^<body^>
echo   ^<script^>
echo     // Simple loading screen
echo     document.body.innerHTML = '^<div style="display: flex; justify-content: center; align-items: center; height: 100vh; background: linear-gradient(135deg, #1a237e 0^%%, #283593 100^%%); color: white; font-family: Arial;"^>^<div style="text-align: center;"^>^<h1^>DrillMaster Pro^</h1^>^<p^>Loading...^</p^>^</div^>^</div^>';
echo   ^</script^>
echo   ^<script src="main.dart.js" type="application/javascript"^>^</script^>
echo ^</body^>
echo ^</html^>
) > "web\index.html"

REM Create simple manifest.json
(
echo {
echo   "name": "DrillMaster Pro",
echo   "short_name": "DrillMaster",
echo   "start_url": ".",
echo   "display": "standalone",
echo   "theme_color": "#1a237e",
echo   "background_color": "#1a237e"
echo }
) > "web\manifest.json"

echo ✅ Web files created!
echo.

echo 🧹 Step 6: Cleaning project...
flutter clean
echo.

echo 📦 Step 7: Getting packages...
flutter pub get
echo.

echo ========================================
echo   FIX COMPLETE! 🎉
echo ========================================
echo.
echo New pubspec.yaml content:
echo --------------------------------
type pubspec.yaml
echo --------------------------------
echo.
echo Next steps:
echo 1. Run: flutter run -d chrome
echo 2. Or: .\run_app.bat
echo.
pause