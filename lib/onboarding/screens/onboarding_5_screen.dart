import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/crack_scan.dart';
import 'package:moni_app/core/animation/ripple_rings.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';

/// 05 Spot Finishing Problems   (Figma: "iPhone 14 & 15 Pro - 6")
class Onboarding5Screen extends StatelessWidget {
  const Onboarding5Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFFFFF), Color(0xFFF5F5F6), Color(0xFFEDEDEF)],
          stops: [0, 0.4, 1],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CanvasZone(
              portrait: Rect.fromLTWH(0, 280, 393, 450),
              landscape: Rect.fromLTWH(0, 0, 426, 393),
              clip: true,
              feather: 0.06,
              children: [
                art('Onboarding 5/001_L_BG_Silver_scan.png', 0, 26, 393, 826),
                // Faint rings expanding behind the wall.
                const Positioned.fill(
                  child: RippleRings(
                    center: Offset(157.6, 495.7),
                    minRadius: 69.5,
                    maxRadius: 309.5,
                    color: AppColors.redBright,
                    maxOpacity: 0.3,
                  ),
                ),
                // Cracks form, then the grid and the brackets scan the right face.
                const Positioned(
                  left: 0,
                  top: 26,
                  width: 393,
                  height: 826,
                  child: CrackScan(),
                ),
                // "OB · Fade" layer
                const Positioned(
                  left: 0,
                  top: 632,
                  width: 393,
                  height: 220,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x00EDEDEF),
                          Color(0xE6EDEDEF),
                          Color(0xFFEDEDEF),
                        ],
                        stops: [0, 0.7, 1],
                      ),
                    ),
                  ),
                ),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(0, 110, 393, 225),
              landscape: Rect.fromLTWH(430, 70, 393, 225),
              children: [
                onboardingCopy(
                  '05',
                  const [
                    [Seg('Spot')],
                    [Seg('Finishing Problems', red: true)],
                  ],
                  'Identify construction defects\nand incomplete work\nwith precision.',
                ),
              ]),
        ],
      ),
    );
  }
}
