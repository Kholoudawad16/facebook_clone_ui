import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(FacebookClone());
}

class FacebookClone extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Facebook Clone',
      theme: ThemeData(primaryColor: Color(0xFF1877F2), scaffoldBackgroundColor: Colors.white),
      home: SplashScreen(),
    );
  }
}