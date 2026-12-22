import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/ripple_rings.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';

/// 02 Find Deviations Early   (Figma: "iPhone 14 & 15 Pro - 3 · Gradient BG")
class Onboarding2Screen extends StatelessWidget {
  const Onboarding2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: cssGradient(
          123.38303477184292,
          const [Color(0xFFFFFFFF), Color(0xFFF5F5F6), Color(0xFFECECEE)],
          const [0.061765, 0.54382, 0.93824],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CanvasZone(
              portrait: Rect.fromLTWH(0, 330, 393, 370),
              landscape: Rect.fromLTWH(0, 0, 426, 393),
              clip: true,
              feather: 0.06,
              children: [
                art('Onboarding 2/001_L_BG_Red_mist.png', 0, 0, 393, 852),
                // Rings expanding out of the red mist (they replace the still
                // rings that used to be drawn into the background image).
                const Positioned.fill(
                  child: RippleRings(
                    center: Offset(191.7, 520.7),
                    minRadius: 84,
                    maxRadius: 344,
                    color: AppColors.redBright,
                  ),
                ),
                art('Onboarding 2/002_L_OB_Illustration.png', 0, 317, 384, 411),
                art('Onboarding 2/003_L_OB_Illustration.png', 0, 317, 384, 209),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(0, 110, 393, 225),
              landscape: Rect.fromLTWH(430, 70, 393, 225),
              children: [
                onboardingCopy(
                  '02',
                  const [
                    [Seg('Find')],
                    [Seg('Deviations', red: true), Seg(' Early')],
                  ],
                  'Automatically compare\non-site results with your\nBIM/CAD model.',
                ),
              ]),
        ],
      ),
    );
  }
}
