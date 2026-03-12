import 'package:flutter/material.dart';
import 'package:ofood/constants/app_ui_constants.dart';
import 'package:ofood/features/onboarding/widgets/badge_view.dart';
import 'package:ofood/features/onboarding/widgets/page_indicator.dart';
import 'package:ofood/resources/app_colors.dart';
import 'package:ofood/shared_widgets/app_text_rich.dart';

class OnboardingNavigation extends StatelessWidget {
  const OnboardingNavigation({super.key, required this.pageIndex});

  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    return Row( 
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            BadgeView(pageIndex: pageIndex),

            SizedBox(height: 10),

            PageIndicator(pageIndex: pageIndex)
            
          ],
        ),

        AppTextRich(
          originalText: '${pageIndex + 1}',
          highlightedText: '/${AppUiConstants.onboardingPages.length}',
          originalTextStyle: TextStyle(color: AppColors.blackColor, fontWeight: FontWeight.bold),
          highlightedTextStyle: TextStyle(color: AppColors.grey62Color),
        )
      ],
    );
  }
}
