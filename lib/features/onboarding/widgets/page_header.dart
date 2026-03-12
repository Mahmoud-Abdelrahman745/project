import 'package:flutter/material.dart';
import 'package:ofood/constants/app_ui_constants.dart';
import 'package:ofood/features/auth/sign_up_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PageHeader extends StatelessWidget {
  const PageHeader({super.key, required this.pageIndex});
  final int pageIndex;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        IconButton(
          onPressed: () async{
            final prefs = await SharedPreferences.getInstance();
            await prefs.setBool('showHome', true);

            Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => SignUpPage()),
          );
          },
          icon: Text(
            pageIndex != AppUiConstants.onboardingPages.length - 1
                ? "Skip"
                : '',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ],
    );
  }
}
