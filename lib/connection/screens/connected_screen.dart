import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/lidar_glare.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/core/utils/red_title.dart';
import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/custom widgets/pill_button.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';

class ConnectedScreen extends StatelessWidget {
  const ConnectedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.white, Color(0xFFFBFBFB), Color(0xFFF4F4F6)],
        stops: [0, 0.55, 1],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ScreenSection(
            portrait: Rect.fromLTWH(0, 215, 393, 330),
            landscape: Rect.fromLTWH(0, 0, 426, 393),
            clip: true,
            feather: 0.06,
            children: [Positioned.fill(child: LidarGlare())],
          ),
          ScreenSection(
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
                      redTitle(
                        const [
                          [TitlePart('Connected')],
                          [TitlePart('Successfully!', red: true)],
                        ],
                        interStyle(44, FontWeight.w700, AppColors.ink,
                            line: 48, ls: -0.025),
                      ),
                      textAlign: TextAlign.center,
                      softWrap: false,
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'MONI is online\nand ready.',
                      textAlign: TextAlign.center,
                      style: interStyle(22, FontWeight.w400, AppColors.darkText,
                          line: 28, ls: -0.01),
                    ),
                  ],
                ),
              ),
            ],
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(25, 750, 346, 74),
            landscape: const Rect.fromLTWH(451, 270, 346, 74),
            children: [
              Positioned(
                left: 29,
                top: 756,
                child: PillButton(
                  label: 'Continue',
                  style: PillStyle.red,
                  trailing: Icons.arrow_forward,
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
