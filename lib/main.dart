import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'EmailVerification.dart';
import 'SOS.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🔍 Check login status
  final prefs = await SharedPreferences.getInstance();
  bool isLoggedIn = prefs.getBool("isLoggedIn") ?? false;

  runApp(StudentSafetyApp(isLoggedIn: isLoggedIn));
}

class StudentSafetyApp extends StatelessWidget {
  final bool isLoggedIn;

  const StudentSafetyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Safety',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),

      // 🚦 Decide start page
      home: isLoggedIn ? const SOSPage() : const EmailVerification(),
    );
  }
}
