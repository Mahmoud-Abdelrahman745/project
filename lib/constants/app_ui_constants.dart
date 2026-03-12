import 'package:flutter/material.dart';
import 'package:ofood/models/badge_ui_model.dart';
import 'package:ofood/models/page_ui_model.dart';

class AppUiConstants {
  AppUiConstants._();

  static final List<PageUiModel> onboardingPages = [
    PageUiModel(
      imagePath: "assets/images/image_page1.jpeg",
      title: '''Discover Delicious
Food Near You''',
      description:
          '''Explore a world of flavors from hundreds of local restaurants and top chefs, all in one place.''',
    ),

    PageUiModel(
      imagePath: "assets/images/image_page2.jpeg",
      title: '''Order Your Favorite
Meals with Ease''',
      description:
          '''Browse menus, customize your order, and checkout in seconds. It's that simple — just a few taps away.''',
    ),

    PageUiModel(
      imagePath: "assets/images/image_page3.jpeg",
      title: '''Lightning Fast
Delivery to Your Door''',
      description:
          '''Track your order in real time. Our riders are always ready to bring freshly prepared meals straight to you.''',
    ),
  ];

  static List<BadgeUiModel> badgeList = [
    BadgeUiModel(
      badgeText: "100+ Cuisines",
      badgeColor: Colors.orange,
      badgeIcon: Icons.restaurant_menu,
    ),
    BadgeUiModel(
      badgeText: "Fresh & Healthy",
      badgeColor: Colors.green,
      badgeIcon: Icons.star,
    ),
    BadgeUiModel(
      badgeText: "30 Min or Less",
      badgeColor: Colors.deepPurpleAccent,
      badgeIcon: Icons.access_time_rounded,
    ),
  ];
}

