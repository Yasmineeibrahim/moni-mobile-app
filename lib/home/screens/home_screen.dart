import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/home_tile.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/sleep_card.dart';
import 'package:moni_app/custom widgets/status_icons.dart';
import 'package:moni_app/custom widgets/stop_button.dart';
import 'package:moni_app/custom widgets/survey_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      gradient: AppColors.lightScreen,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ScreenSection(
              portrait: Rect.fromLTWH(0, 55, 393, 385),
              landscape: Rect.fromLTWH(0, 4, 426, 385),
              children: [
                StatusIcons(
                    left: 29,
                    top: 66,
                    gap: 16,
                    wifiSize: 22,
                    signalSize: 24,
                    batterySize: 26,
                    signalBars: true),
                StopButton(
                    left: 255,
                    top: 65,
                    big: true,
                    onTap: () => openOnHold(context)),
                Positioned(
                  left: 29,
                  top: 120,
                  child: Text('Welcome Back',
                      style: interStyle(34, FontWeight.w700, AppColors.ink,
                          line: 40, ls: -0.03)),
                ),
                Positioned(
                  left: 29,
                  top: 162,
                  child: Text('Ready for a new survey?',
                      style: interStyle(18, FontWeight.w400, AppColors.muted,
                          line: 24, ls: -0.005)),
                ),
                Positioned(
                  left: 29,
                  top: 196,
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                        color: AppColors.redBright,
                        borderRadius: BorderRadius.circular(2)),
                  ),
                ),
                const SurveyCard(),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(18, 440, 357, 385),
              landscape: Rect.fromLTWH(426, 4, 426, 385),
              children: [
                const HomeTile(
                    left: 29,
                    title: 'Drive',
                    subtitle: 'Control movement',
                    iconFile: 'Home/010_ic_Icon.png',
                    tab: 1),
                const HomeTile(
                    left: 205,
                    title: 'Map',
                    subtitle: 'View & explore',
                    iconFile: 'Home/012_ic_Icon.png',
                    tab: 2),
                const SleepCard(),
                const BottomNavBar(active: 0),
              ]),
        ],
      ),
    );
  }
}
