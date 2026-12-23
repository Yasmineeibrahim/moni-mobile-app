import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/ripple_rings.dart';
import 'package:moni_app/core/animation/rotating_room.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/custom widgets/pill_button.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/title_header.dart';
import 'package:moni_app/scanning/cubits/capture_mode.dart';
import 'package:moni_app/scanning/cubits/scanning_cubit.dart';
import 'package:moni_app/scanning/screens/draw_zone_screen.dart';
import 'package:moni_app/scanning/screens/scan_screen.dart';

class CaptureScreen extends StatelessWidget {
  const CaptureScreen({super.key});

  void _choose(BuildContext context, CaptureMode mode, Widget next) {
    context.read<ScanningCubit>().selectMode(mode);
    Navigator.of(context).push(fadeRoute(next));
  }

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      gradient: AppColors.lightScreen,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ScreenSection(
              portrait: Rect.fromLTWH(163, 0, 230, 290),
              landscape: Rect.fromLTWH(622, 0, 230, 290),
              clip: true,
              children: [
                Positioned.fill(
                  child: RippleRings(
                    center: Offset(382.1, 69.8),
                    minRadius: 30,
                    maxRadius: 215,
                    color: AppColors.redBright,
                    maxOpacity: 0.32,
                  ),
                ),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(0, 225, 393, 300),
              landscape: Rect.fromLTWH(0, 0, 426, 300),
              clip: true,
              feather: 0.06,
              children: [
                FigmaImage('Capture/001_L_BG_Rings.png', 0, 0, 393, 852),
                const Positioned(
                  left: 0,
                  top: 232,
                  width: 393,
                  height: 280,
                  child: RotatingRoom(),
                ),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(0, 55, 393, 170),
              landscape: Rect.fromLTWH(426, 0, 393, 170),
              children: [
                TitleHeader(
                    title: const [TitlePart('Capture')],
                    subtitle: 'What should MONI capture?'),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(20, 525, 355, 212),
              landscape: Rect.fromLTWH(445, 175, 355, 212),
              children: [
                Positioned(
                  left: 29,
                  top: 531,
                  child: PillButton(
                    label: 'Draw a Zone',
                    style: PillStyle.red,
                    spread: true,
                    icon: Icons.draw_outlined,
                    trailing: Icons.chevron_right,
                    iconSize: 24,
                    gap: 12,
                    onTap: () => _choose(
                        context, CaptureMode.drawZone, const DrawZoneScreen()),
                  ),
                ),
                Positioned(
                  left: 29,
                  top: 601,
                  child: PillButton(
                    label: 'Cover Everything',
                    spread: true,
                    trailing: Icons.chevron_right,
                    iconColor: AppColors.redBright,
                    iconSize: 24,
                    gap: 12,
                    icon: Icons.crop_free,
                    onTap: () => _choose(context, CaptureMode.coverEverything,
                        const ScanScreen()),
                  ),
                ),
                Positioned(
                  left: 29,
                  top: 671,
                  child: PillButton(
                    label: 'Go Straight',
                    spread: true,
                    trailing: Icons.chevron_right,
                    iconColor: AppColors.redBright,
                    iconSize: 24,
                    gap: 12,
                    icon: Icons.north_east,
                    onTap: () => _choose(
                        context, CaptureMode.goStraight, const ScanScreen()),
                  ),
                ),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(20, 738, 355, 85),
              landscape: Rect.fromLTWH(35, 305, 355, 85),
              children: [
                const BottomNavBar(active: 2),
              ]),
        ],
      ),
    );
  }
}
