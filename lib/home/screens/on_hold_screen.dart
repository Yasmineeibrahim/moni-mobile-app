import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/ripple_rings.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/custom widgets/pill_button.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/title_header.dart';

class OnHoldScreen extends StatelessWidget {
  const OnHoldScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.white, Color(0xFFFFF5F6), Color(0xFFFDEEF0)],
        stops: [0, 0.55, 1],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ScreenSection(
              portrait: Rect.fromLTWH(0, 200, 393, 390),
              landscape: Rect.fromLTWH(0, 0, 426, 393),
              clip: true,
              feather: 0.06,
              children: [
                FigmaImage('On Hold/001_L_BG_Circle.png', 140, 120, 253, 600),
                FigmaImage(
                    'On Hold/002_L_OB_Illustration.png', 16, 226, 372, 346),
                const Positioned.fill(
                  child: RippleRings(
                    center: Offset(214, 456),
                    minRadius: 25,
                    maxRadius: 125,
                    squash: 0.327,
                    dashed: false,
                    count: 4,
                    color: AppColors.redBright,
                    maxOpacity: 0.9,
                    strokeWidth: 1.6,
                    duration: Duration(seconds: 4),
                  ),
                ),
                FigmaImage(
                    'On Hold/037_p_Pin.png', 148.67, 292.67, 131.67, 162.67),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(0, 55, 393, 170),
              landscape: Rect.fromLTWH(426, 4, 393, 170),
              children: [
                TitleHeader(title: const [
                  TitlePart('On '),
                  TitlePart('Hold', red: true)
                ], subtitle: 'MONI lost its position.'),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(20, 592, 355, 138),
              landscape: Rect.fromLTWH(445, 176, 355, 138),
              children: [
                Positioned(
                  left: 29,
                  top: 598,
                  child: PillButton(
                    label: 'Carry On',
                    style: PillStyle.red,
                    trailing: Icons.arrow_forward,
                    onTap: () => goHome(context),
                  ),
                ),
                Positioned(
                  left: 29,
                  top: 668,
                  child: PillButton(
                    label: 'Drive It Myself',
                    icon: Icons.sports_esports_outlined,
                    iconColor: AppColors.redBright,
                    iconSize: 26,
                    gap: 10,
                    onTap: () => goTab(context, 1),
                  ),
                ),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(20, 738, 355, 85),
              landscape: Rect.fromLTWH(445, 306, 355, 85),
              children: [
                const BottomNavBar(active: 0),
              ]),
        ],
      ),
    );
  }
}
