import 'package:flutter/material.dart';
import 'theme.dart';
import 'pages/sign_in_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login Adam',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SignInPage(),
    );
  }
}
