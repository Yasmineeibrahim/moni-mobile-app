import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/lidar_glare.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';

// ---------------------------------------------------------------------------
// Screen 10: Connected Successfully!   (Figma: "iPhone 14 & 15 Pro - 10")
// ---------------------------------------------------------------------------
class ConnectedScreen extends StatelessWidget {
  const ConnectedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PhoneCanvas(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.white, Color(0xFFFBFBFB), Color(0xFFF4F4F6)],
        stops: [0, 0.55, 1],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // The breathing glow, the LiDAR dome and its glaring rims.
          const CanvasZone(
            portrait: Rect.fromLTWH(0, 215, 393, 330),
            landscape: Rect.fromLTWH(0, 0, 426, 393),
            clip: true,
            feather: 0.06,
            children: [Positioned.fill(child: LidarGlare())],
          ),
          CanvasZone(
            portrait: const Rect.fromLTWH(0, 100, 393, 185),
            landscape: const Rect.fromLTWH(430, 50, 393, 185),
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 108,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text.rich(
                      richLines(
                        const [
                          [Seg('Connected')],
                          [Seg('Successfully!', red: true)],
                        ],
                        inter(44, FontWeight.w700, AppColors.ink,
                            line: 48, ls: -0.025),
                      ),
                      textAlign: TextAlign.center,
                      softWrap: false,
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'MONI is online\nand ready.',
                      textAlign: TextAlign.center,
                      style: inter(22, FontWeight.w400, AppColors.darkText,
                          line: 28, ls: -0.01),
                    ),
                  ],
                ),
              ),
            ],
          ),
          CanvasZone(
            portrait: const Rect.fromLTWH(25, 750, 346, 74),
            landscape: const Rect.fromLTWH(451, 270, 346, 74),
            children: [
              Positioned(
                left: 29,
                top: 756,
                child: PrimaryButton(
                  label: 'Continue',
                  onTap: () => goHome(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
