import 'package:flutter/material.dart';
import 'package:ofood/constants/app_ui_constants.dart';

class PageFooter extends StatelessWidget {
  const PageFooter({
    super.key,
    required this.PageIndex,
    required this.onNext,
    required this.onPrev
  });

  final int PageIndex;
  final VoidCallback onNext;
  final VoidCallback onPrev;


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16 , vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Visibility(
            visible: PageIndex != 0,
            maintainAnimation: true,
            maintainSize: true,
            maintainState: true,
            child: IconButton(
              onPressed: onPrev,
              icon: Icon(  
                Icons.arrow_back_ios
              ),
            ),
          ),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFF8551), Color(0xFFFF6721)], // ألوان تقريبية للبرتقالي
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: ElevatedButton(
              onPressed: onNext,
              style: TextButton.styleFrom(
                backgroundColor: Colors.transparent, // شفاف عشان يبان الـ Container اللي وراه
                shadowColor: Colors.transparent,     // بنلغي ظل الزرار الأصلي
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),  
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    PageIndex != AppUiConstants.onboardingPages.length - 1
                    ? "Next"
                    : "Get Started",
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  SizedBox(width: 10),
                  Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white), 
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}