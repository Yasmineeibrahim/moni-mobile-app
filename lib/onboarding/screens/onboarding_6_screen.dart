import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/floating_tiles.dart';
import 'package:moni_app/core/animation/ripple_rings.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';

/// 06 All Your Insights in One Place   (Figma: "iPhone 14 & 15 Pro - 7")
class Onboarding6Screen extends StatelessWidget {
  const Onboarding6Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: cssGradient(
          119.96708288444083,
          const [Color(0xFFFFFFFF), Color(0xFFF5F5F6), Color(0xFFEEEEF0)],
          const [0.044444, 0.5, 0.95556],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CanvasZone(
              portrait: Rect.fromLTWH(0, 300, 393, 420),
              landscape: Rect.fromLTWH(0, 0, 426, 393),
              clip: true,
              feather: 0.06,
              children: [
                art('Onboarding 6/001_L_BG_Red_haze.png', 0, 0, 393, 852),
                // Rings expanding out of the red haze.
                const Positioned.fill(
                  child: RippleRings(
                    center: Offset(204.5, 524.9),
                    minRadius: 44.4,
                    maxRadius: 304.4,
                    color: AppColors.redBright,
                  ),
                ),
                // Glass base with the four tiles floating above it.
                const Positioned.fill(child: FloatingTiles()),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(0, 110, 393, 225),
              landscape: Rect.fromLTWH(430, 70, 393, 225),
              children: [
                onboardingCopy(
                  '06',
                  const [
                    [Seg('All Your Insights')],
                    [Seg('in '), Seg('One Place', red: true)],
                  ],
                  '3D models, reports, heatmaps,\nand safety results — unified\nand accessible.',
                ),
              ]),
        ],
      ),
    );
  }
}
