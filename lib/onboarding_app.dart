import 'package:flutter/material.dart';

import 'package:ofood/splash_screen.dart';

class OnboardingApp extends StatelessWidget {
  const OnboardingApp({super.key}); 
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen()
    );
  }
}

