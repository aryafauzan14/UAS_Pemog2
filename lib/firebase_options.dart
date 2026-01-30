// lib/firebase_options.dart
// File ini digenerate oleh flutterfire configure
// Untuk sementara kita buat manual

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyD8N7vYpzQxVtYQ7QkLmZ5nHjK8lP9oR2s',
    authDomain: 'drillmaster-pro.firebaseapp.com',
    projectId: 'drillmaster-pro',
    storageBucket: 'drillmaster-pro.appspot.com',
    messagingSenderId: '123456789012',
    appId: '1:123456789012:web:abcdef1234567890',
    measurementId: 'G-ABCDEF1234',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyA1B2C3D4E5F6G7H8I9J0K1L2M3N4O5P6Q7',
    authDomain: 'drillmaster-pro.firebaseapp.com',
    projectId: 'drillmaster-pro',
    storageBucket: 'drillmaster-pro.appspot.com',
    messagingSenderId: '123456789012',
    appId: '1:123456789012:android:abcdef1234567890',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyA1B2C3D4E5F6G7H8I9J0K1L2M3N4O5P6Q7',
    authDomain: 'drillmaster-pro.firebaseapp.com',
    projectId: 'drillmaster-pro',
    storageBucket: 'drillmaster-pro.appspot.com',
    messagingSenderId: '123456789012',
    appId: '1:123456789012:ios:abcdef1234567890',
    iosClientId: 'com.googleusercontent.apps.123456789012-abcdef',
    iosBundleId: 'com.example.drillmasterPro',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyA1B2C3D4E5F6G7H8I9J0K1L2M3N4O5P6Q7',
    authDomain: 'drillmaster-pro.firebaseapp.com',
    projectId: 'drillmaster-pro',
    storageBucket: 'drillmaster-pro.appspot.com',
    messagingSenderId: '123456789012',
    appId: '1:123456789012:ios:abcdef1234567890',
    iosClientId: 'com.googleusercontent.apps.123456789012-abcdef',
    iosBundleId: 'com.example.drillmasterPro',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyD8N7vYpzQxVtYQ7QkLmZ5nHjK8lP9oR2s',
    authDomain: 'drillmaster-pro.firebaseapp.com',
    projectId: 'drillmaster-pro',
    storageBucket: 'drillmaster-pro.appspot.com',
    messagingSenderId: '123456789012',
    appId: '1:123456789012:web:abcdef1234567890',
  );
}