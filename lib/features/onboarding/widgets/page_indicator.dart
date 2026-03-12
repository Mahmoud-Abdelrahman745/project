import 'package:flutter/material.dart';
import 'package:ofood/constants/app_ui_constants.dart';
import 'package:ofood/resources/app_colors.dart';

class PageIndicator extends StatelessWidget {
  const PageIndicator({super.key, required this.pageIndex});

  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: AppUiConstants.onboardingPages
            .map(
              (e) => AnimatedContainer(
                duration: Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                width: pageIndex == AppUiConstants.onboardingPages.indexOf(e)
                    ? 30
                    : 10,
                height: 8,
                decoration: BoxDecoration(
                  color: pageIndex == AppUiConstants.onboardingPages.indexOf(e)
                      ? AppUiConstants.badgeList[pageIndex].badgeColor
                      : AppColors.darkBlue17ColorWithOpacetiy,
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
