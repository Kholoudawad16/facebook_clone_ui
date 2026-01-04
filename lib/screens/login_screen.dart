import 'package:flutter/material.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.facebook, size: 100, color: Color(0xFF1877F2)),
            SizedBox(height: 40),
            TextField(decoration: InputDecoration(hintText: 'Mobile Number or Email', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)))),
            SizedBox(height: 15),
            TextField(obscureText: true, decoration: InputDecoration(hintText: 'Password', border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)))),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen())),
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF1877F2)),
                child: Text("Log In", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
            TextButton(onPressed: () {}, child: Text("Forgot Password?", style: TextStyle(color: Colors.black))),
            Spacer(),
            OutlinedButton(onPressed: () {}, child: Text("Create New Account"), style: OutlinedButton.styleFrom(minimumSize: Size(double.infinity, 45))),
          ],
        ),
      ),
    );
  }
}