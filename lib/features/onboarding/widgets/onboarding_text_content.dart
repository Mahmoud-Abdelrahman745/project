import 'package:flutter/material.dart';
import 'package:ofood/resources/app_colors.dart';

class OnboardingTextContent extends StatelessWidget {
  const OnboardingTextContent({super.key, required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30 , bottom: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: AppColors.blackColor,
              fontWeight: FontWeight.w800,
              fontSize: 20,
            ),
          ),
          SizedBox(height: 10,),
          Text(
            description,
            style: TextStyle(
              color: AppColors.greyA0Color,
            ),
          ),
        ],
      ),
    );
  }
}
