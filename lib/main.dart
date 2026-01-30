// lib/main.dart
import 'package:flutter/material.dart';
import 'login_page.dart';
import 'dashboard_page.dart';
import 'register_page.dart';
import 'about_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DrillMaster Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF1a237e),
          secondary: Color(0xFFff9800),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1a237e),
          centerTitle: true,
        ),
        useMaterial3: true,
      ),
      home: const LoginPage(),
      routes: {
        '/dashboard': (context) => const DashboardPage(),
        '/register': (context) => const RegisterPage(),
        '/about': (context) => const AboutPage(),
      },
    );
  }
}