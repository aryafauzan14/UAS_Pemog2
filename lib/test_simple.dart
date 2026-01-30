// lib/test_simple.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

void testSimpleFirebase() async {
  print('🔧 Testing simple Firebase setup...');
  
  try {
    // Initialize
    await Firebase.initializeApp();
    print('✅ Firebase.initializeApp() successful');
    
    // Test Auth
    final auth = FirebaseAuth.instance;
    print('✅ FirebaseAuth instance created');
    
    // Try to get current user
    final user = auth.currentUser;
    print('👤 Current user: ${user?.email ?? "Not logged in"}');
    
    print('🎉 Basic Firebase test passed!');
    
  } catch (e) {
    print('❌ Error: $e');
    print('💡 Tips: Pastikan Firebase project sudah dibuat di console.firebase.google.com');
  }
}