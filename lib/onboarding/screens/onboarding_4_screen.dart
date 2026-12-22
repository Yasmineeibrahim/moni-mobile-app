import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/ripple_rings.dart';
import 'package:moni_app/core/animation/shield_reveal.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';

/// 04 Run Safety Inspections   (Figma: "iPhone 14 & 15 Pro - 5 · Gradient BG")
class Onboarding4Screen extends StatelessWidget {
  const Onboarding4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: cssGradient(
          236.61696522815708,
          const [Color(0xFFFFFFFF), Color(0xFFF4F4F5), Color(0xFFE8E8EA)],
          const [0.061765, 0.5, 0.93824],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CanvasZone(
              portrait: Rect.fromLTWH(0, 290, 393, 520),
              landscape: Rect.fromLTWH(0, 0, 426, 393),
              clip: true,
              feather: 0.06,
              children: [
                art('Onboarding 4/001_L_BG_Graphite.png', 0, 0, 393, 852),
                // Rings expanding out of the red glow.
                const Positioned.fill(
                  child: RippleRings(
                    center: Offset(269.6, 423.3),
                    minRadius: 62,
                    maxRadius: 272,
                    color: AppColors.redBright,
                  ),
                ),
                // Brackets open, then the shield and the helmet appear.
                const Positioned(
                  left: 0,
                  top: 292,
                  width: 393,
                  height: 560,
                  child: ShieldReveal(),
                ),
                // The robot, in front of the hologram.
                art('Onboarding 4/002_L_OB_Illustration.png', 0, 292, 393, 560),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(0, 110, 393, 225),
              landscape: Rect.fromLTWH(430, 70, 393, 225),
              children: [
                onboardingCopy(
                  '04',
                  const [
                    [Seg('Run')],
                    [Seg('Safety '), Seg('Inspections', red: true)],
                  ],
                  'Detect hazards, ensure\ncompliance, and keep\nyour site safe.',
                ),
              ]),
        ],
      ),
    );
  }
}
