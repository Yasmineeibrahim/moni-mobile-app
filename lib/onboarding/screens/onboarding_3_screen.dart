import 'package:flutter/material.dart';

import 'package:moni_app/core/animation/moving_heatmap.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';

/// 03 Generate Clear Heatmaps   (Figma: "iPhone 14 & 15 Pro - 4 · Gradient BG")
class Onboarding3Screen extends StatelessWidget {
  const Onboarding3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFFFFF), Color(0xFFF6F6F7), Color(0xFFEAEAEC)],
          stops: [0, 0.45, 1],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CanvasZone(
              portrait: Rect.fromLTWH(0, 270, 393, 512),
              landscape: Rect.fromLTWH(0, 0, 426, 393),
              clip: true,
              feather: 0.06,
              children: [
                art('Onboarding 3/001_L_BG_Red_glow.png', 0, 0, 393, 852),
                art('Onboarding 3/002_L_OB_Illustration.png', 0, 270, 393, 512),
                // Heat moving around the room, with the tile grid glowing on top.
                const Positioned(
                  left: 0,
                  top: 270,
                  width: 393,
                  height: 512,
                  child: MovingHeatmap(),
                ),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(0, 110, 393, 225),
              landscape: Rect.fromLTWH(430, 70, 393, 225),
              children: [
                onboardingCopy(
                  '03',
                  const [
                    [Seg('Generate')],
                    [Seg('Clear '), Seg('Heatmaps', red: true)],
                  ],
                  'Visualize deviations, risks,\nand key areas at a glance.',
                ),
              ]),
        ],
      ),
    );
  }
}
