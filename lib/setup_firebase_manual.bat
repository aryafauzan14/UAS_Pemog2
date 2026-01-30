@echo off
echo ========================================
echo   FIREBASE MANUAL SETUP GUIDE
echo ========================================
echo.

color 0B

echo 📋 STEP-BY-STEP FIREBASE SETUP:
echo.
echo 1. OPEN BROWSER: https://console.firebase.google.com/
echo 2. CLICK: "Add project"
echo 3. NAME: "drillmaster-pro"
echo 4. ENABLE Google Analytics (optional)
echo 5. CLICK: "Create project"
echo.
echo ⏳ Waiting for you to create project... (Press any key when done)
pause
cls

echo.
echo 🔧 SETUP FIRESTORE DATABASE:
echo 1. In sidebar, click "Firestore Database"
echo 2. Click "Create database"
echo 3. Select "Start in test mode"
echo 4. Location: "asia-southeast2" (Jakarta)
echo 5. Click "Enable"
echo.
pause
cls

echo.
echo 🔐 SETUP AUTHENTICATION:
echo 1. In sidebar, click "Authentication"
echo 2. Click "Get started"
echo 3. Click "Email/Password"
echo 4. Enable "Email/Password"
echo 5. Click "Save"
echo.
pause
cls

echo.
echo 🌐 ADD WEB APP:
echo 1. Click Web icon (</>)
echo 2. App nickname: "DrillMaster Pro Web"
echo 3. ☑ Also setup Firebase Hosting
echo 4. Click "Register app"
echo.
echo 📋 COPY THIS CONFIG:
echo.
echo const firebaseConfig = {
echo   apiKey: "COPY_YOUR_API_KEY",
echo   authDomain: "drillmaster-pro.firebaseapp.com",
echo   projectId: "drillmaster-pro",
echo   storageBucket: "drillmaster-pro.appspot.com",
echo   messagingSenderId: "YOUR_SENDER_ID",
echo   appId: "YOUR_APP_ID"
echo };
echo.
pause

echo.
echo 🚀 CREATING FIREBASE OPTIONS FILE...
(
echo // lib/firebase_options.dart
echo import 'package:firebase_core/firebase_core.dart';
echo import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;
echo.
echo class DefaultFirebaseOptions {
echo   static FirebaseOptions get currentPlatform {
echo     if ^(kIsWeb^) {
echo       return web;
echo     }
echo     switch ^(defaultTargetPlatform^) {
echo       case TargetPlatform.android:
echo         return android;
echo       case TargetPlatform.iOS:
echo         return ios;
echo       case TargetPlatform.macOS:
echo         return macos;
echo       case TargetPlatform.windows:
echo         return windows;
echo       case TargetPlatform.linux:
echo         throw UnsupportedError^(
echo           'DefaultFirebaseOptions have not been configured for linux'
echo         ^);
echo       default:
echo         throw UnsupportedError^(
echo           'DefaultFirebaseOptions are not supported for this platform.',
echo         ^);
echo     }
echo   }
echo.
echo   static const FirebaseOptions web = FirebaseOptions^(
echo     apiKey: 'PASTE_YOUR_API_KEY_HERE',
echo     authDomain: 'drillmaster-pro.firebaseapp.com',
echo     projectId: 'drillmaster-pro',
echo     storageBucket: 'drillmaster-pro.appspot.com',
echo     messagingSenderId: 'PASTE_YOUR_SENDER_ID',
echo     appId: 'PASTE_YOUR_APP_ID',
echo   ^);
echo }
) > "lib\firebase_options.dart"

echo ✅ Created lib/firebase_options.dart
echo 📝 Please open this file and paste your Firebase config
echo.
pause

echo.
echo 🎉 FIREBASE SETUP COMPLETE!
echo.
echo To run the app:
echo   flutter run -d chrome
echo.
pause