import 'package:flutter/material.dart';
import 'package:ofood/constants/app_ui_constants.dart';
import 'package:ofood/resources/app_colors.dart';

class BadgeView extends StatelessWidget {
  const BadgeView({super.key, required this.pageIndex});

  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            AppUiConstants.badgeList[pageIndex].badgeIcon,
            size: 20,
            color: AppUiConstants.badgeList[pageIndex].badgeColor,
          ),
          SizedBox(width: 4),
          Text(
            AppUiConstants.badgeList[pageIndex].badgeText,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: AppColors.blackColor,
            ),
          ),
        ],
      ),
    );
  }
}