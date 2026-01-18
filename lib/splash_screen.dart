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
    // 3 seconds ke baad auto login screen par chala jayega
    Timer(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  const Color.fromARGB(255, 245, 243, 187),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Green Wallet Icon
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color:  const Color.fromARGB(255, 217, 211, 87).withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.account_balance_wallet, size: 100, color: const Color.fromARGB(255, 86, 82, 6)),
            ),
            SizedBox(height: 20),
            Text(
              "Pocket Bank",
              style: TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}