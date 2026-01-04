import 'dart:async';
import 'package:flutter/material.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const Spacer(),
          const Center(child: Icon(Icons.facebook, size: 100, color: Color(0xFF1877F2))),
          const Spacer(),
          const Text("from", style: TextStyle(color: Colors.grey, fontSize: 16)),
          const Text("Meta", style: TextStyle(color: Color(0xFF1877F2), fontWeight: FontWeight.bold, fontSize: 20)),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}