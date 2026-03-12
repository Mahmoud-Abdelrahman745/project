import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ofood/features/auth/sign_up_screen.dart';
import 'package:ofood/features/onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

@override
void initState() {
  super.initState();
  _navigateAfterSplash();
}

Future<void> _navigateAfterSplash() async {
 
  await Future.delayed(Duration(seconds: 3));


  final prefs = await SharedPreferences.getInstance();
  final bool showHome = prefs.getBool('showHome') ?? false;

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) =>   showHome ? SignUpPage() : OnboardingScreen(),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xffFF6A3D),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.restaurant,
              color: Colors.white,
              size: 100,
            ),
            SizedBox(height: 20),
            Text(
              "OFood",
              style: TextStyle(
                color: Colors.white,
                fontSize: 35,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}