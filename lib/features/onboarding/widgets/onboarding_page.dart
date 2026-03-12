

import 'package:flutter/material.dart';
import 'package:ofood/constants/app_ui_constants.dart';
import 'package:ofood/features/onboarding/widgets/onboarding_navigation.dart';
import 'package:ofood/features/onboarding/widgets/page_header.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.pageIndex});

  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 350,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(15) , bottomRight: Radius.circular(15)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                spreadRadius: 2,
                blurRadius: 25,
                offset: Offset(0, 15),
              ),
            ],
            image: DecorationImage(
              fit: BoxFit.fill,
              image: AssetImage(
                AppUiConstants.onboardingPages[pageIndex].imagePath,
              ),
            ),
          ),
        ),
        Positioned(top: 20, right: 20, left: 20, child: PageHeader(pageIndex: pageIndex,)),

        Positioned(
          bottom: 5,
          right: 20,
          left: 20,
          child: OnboardingNavigation(pageIndex: pageIndex),
        ),
      ],
    );
  }
}
