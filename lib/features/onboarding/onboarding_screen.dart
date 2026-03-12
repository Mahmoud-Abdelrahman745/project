import 'package:flutter/material.dart';
import 'package:ofood/constants/app_ui_constants.dart';
import 'package:ofood/features/auth/sign_up_screen.dart';
import 'package:ofood/features/onboarding/widgets/onboarding_page.dart';
import 'package:ofood/features/onboarding/widgets/onboarding_text_content.dart';
import 'package:ofood/features/onboarding/widgets/page_footer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          OnboardingPage(pageIndex: pageIndex),
          
          OnboardingTextContent(
            title: AppUiConstants.onboardingPages[pageIndex].title,
            description: AppUiConstants.onboardingPages[pageIndex].description,
          ),

          PageFooter(
            PageIndex: pageIndex,
            onNext: () async{
              if (pageIndex != AppUiConstants.onboardingPages.length - 1) {
                setState(() {
                  pageIndex++;
                });
              }
              else {
                final prefs = await SharedPreferences.getInstance();
                await prefs.setBool('showHome', true);

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => SignUpPage ()), 
                );
              }
            },
            onPrev: () {
              setState(() {
                pageIndex--;
              });
            },
          ),
        ],
      ),
    );
  }
}
