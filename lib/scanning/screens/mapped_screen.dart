import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/mapped_reveal.dart';
import 'package:moni_app/core/animation/ripple_rings.dart';
import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/pill_button.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/title_header.dart';
import 'package:moni_app/viewing/screens/scans_2d_screen.dart';

class MappedScreen extends StatelessWidget {
  const MappedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFFFEFEFE),
          Color(0xFFF9F0F2),
          Color(0xFFF1EEF1),
          Color(0xFFEDE6E9),
        ],
        stops: [0, 0.35, 0.8, 1],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ScreenSection(
            portrait: const Rect.fromLTWH(0, 220, 393, 360),
            landscape: const Rect.fromLTWH(0, 0, 426, 393),
            clip: true,
            feather: 0.06,
            children: [
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment(-0.06, -0.01),
                      radius: 0.8,
                      colors: [
                        Color(0x47F23A4B),
                        Color(0x1FF23A4B),
                        Color(0x00F23A4B),
                      ],
                      stops: [0, 0.45, 1],
                    ),
                  ),
                ),
              ),
              const Positioned.fill(
                child: RippleRings(
                  center: Offset(185, 423),
                  minRadius: 44,
                  maxRadius: 340,
                  count: 5,
                  color: AppColors.redBright,
                  maxOpacity: 0.35,
                ),
              ),
              const MappedReveal(),
            ],
          ),
          const ScreenSection(
            portrait: Rect.fromLTWH(0, 55, 393, 165),
            landscape: Rect.fromLTWH(436, 4, 393, 165),
            children: [
              TitleHeader(
                title: [TitlePart('Mapped.')],
                subtitle: 'Your digital twin is ready.',
              ),
            ],
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(20, 585, 355, 140),
            landscape: const Rect.fromLTWH(455, 165, 355, 140),
            children: [
              const Positioned(
                left: 74,
                top: 591,
                child: PillButton(
                  label: 'Saved to Scans',
                  icon: Icons.folder_outlined,
                  width: 247,
                  height: 50,
                ),
              ),
              Positioned(
                left: 29,
                top: 660,
                child: PillButton(
                  label: 'Open scan',
                  icon: Icons.map_outlined,
                  style: PillStyle.red,
                  onTap: () => Navigator.of(context)
                      .push(fadeRoute(const Scans2dScreen())),
                ),
              ),
            ],
          ),
          const ScreenSection(
            portrait: Rect.fromLTWH(20, 738, 355, 85),
            landscape: Rect.fromLTWH(455, 300, 355, 85),
            children: [BottomNavBar(active: 2)],
          ),
        ],
      ),
    );
  }
}
