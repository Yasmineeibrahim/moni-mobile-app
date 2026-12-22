import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/dot_wave.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';

/// 01 Meet MONI   (Figma: "iPhone 14 & 15 Pro - 1")
///
/// The illustration is built from its separate Figma layers so the still
/// dot wings can be replaced by the animated [DotWave] behind the robot.
class Onboarding1Screen extends StatelessWidget {
  const Onboarding1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFFFFFF),
            Color(0xFFFFF6F8),
            Color(0xFFFCF3F5),
            Color(0xFFF2EDEF),
          ],
          stops: [0, 0.45, 0.8, 1],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CanvasZone(
              portrait: Rect.fromLTWH(0, 300, 393, 480),
              landscape: Rect.fromLTWH(0, 0, 426, 393),
              clip: true,
              feather: 0.06,
              children: [
                art('Onboarding 1/001_L_BG_Red_haze.png', 0, 0, 393, 852),
                const Positioned.fill(child: DotWave()),
                // Robot and floor, back to front (positions measured from the
                // Figma "OB · Illustration" group).
                art('Onboarding 1/005_p_Floor_fade.png', 0, 582, 393, 270),
                art('Onboarding 1/006_I_Floor_glow.png', 25, 673, 330, 93.7),
                art('Onboarding 1/007_p_Reflection.png', 0, 712, 393, 64),
                art('Onboarding 1/010_I_MONA_robot.png', 73.5, 385.5, 219.9,
                    330.1),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(0, 78, 393, 235),
              landscape: Rect.fromLTWH(430, 60, 393, 235),
              children: [
                Positioned(
                  left: 28,
                  top: 84,
                  child: Text('01',
                      style:
                          inter(16, FontWeight.w500, AppColors.ink, ls: 0.02)),
                ),
                // Headline, centred on the screen
                Positioned(
                  left: 0,
                  right: 0,
                  top: 126,
                  child: Column(
                    children: [
                      Text('Meet',
                          textAlign: TextAlign.center,
                          style: inter(44, FontWeight.w700, AppColors.ink,
                              line: 48, ls: -0.025)),
                      Text('MONI',
                          textAlign: TextAlign.center,
                          style: inter(66, FontWeight.w800, AppColors.redText,
                              line: 68, ls: -0.03)),
                      const SizedBox(height: 14),
                      Text('From your site\nto a digital twin.',
                          textAlign: TextAlign.center,
                          style: inter(20, FontWeight.w400, AppColors.body,
                              line: 26, ls: -0.01)),
                    ],
                  ),
                ),
              ]),
        ],
      ),
    );
  }
}
