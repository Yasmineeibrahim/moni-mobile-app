import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/ripple_rings.dart';
import 'package:moni_app/core/animation/rotating_room.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';
import 'package:moni_app/scanning/cubits/scanning_cubit.dart';
import 'package:moni_app/scanning/screens/draw_zone_screen.dart';
import 'package:moni_app/scanning/screens/scan_screen.dart';

// ---------------------------------------------------------------------------
// Screen 20: Capture   (Figma: "iPhone 14 & 15 Pro - 20")
// ---------------------------------------------------------------------------
class CaptureScreen extends StatelessWidget {
  const CaptureScreen({super.key});

  void _choose(BuildContext context, CaptureMode mode, Widget next) {
    context.read<ScanningCubit>().selectMode(mode);
    Navigator.of(context).push(fadeRoute(next));
  }

  @override
  Widget build(BuildContext context) {
    return PhoneCanvas(
      gradient: AppColors.lightScreen,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const CanvasZone(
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
          CanvasZone(
              portrait: Rect.fromLTWH(0, 225, 393, 300),
              landscape: Rect.fromLTWH(0, 0, 426, 300),
              clip: true,
              feather: 0.06,
              children: [
                art('Capture/001_L_BG_Rings.png', 0, 0, 393, 852),
                const Positioned(
                  left: 0,
                  top: 232,
                  width: 393,
                  height: 280,
                  child: RotatingRoom(),
                ),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(0, 55, 393, 170),
              landscape: Rect.fromLTWH(426, 0, 393, 170),
              children: [
                ...screenHeader(context, const [Seg('Capture')],
                    'What should MONI capture?'),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(20, 525, 355, 212),
              landscape: Rect.fromLTWH(445, 175, 355, 212),
              children: [
                Positioned(
                  left: 29,
                  top: 531,
                  child: WideActionButton(
                    label: 'Draw a Zone',
                    leading: Icons.draw_outlined,
                    onTap: () => _choose(
                        context, CaptureMode.drawZone, const DrawZoneScreen()),
                  ),
                ),
                Positioned(
                  left: 29,
                  top: 601,
                  child: OptionRow(
                    label: 'Cover Everything',
                    icon: Icons.crop_free,
                    onTap: () => _choose(context, CaptureMode.coverEverything,
                        const ScanScreen()),
                  ),
                ),
                Positioned(
                  left: 29,
                  top: 671,
                  child: OptionRow(
                    label: 'Go Straight',
                    icon: Icons.north_east,
                    onTap: () => _choose(
                        context, CaptureMode.goStraight, const ScanScreen()),
                  ),
                ),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(20, 738, 355, 85),
              landscape: Rect.fromLTWH(35, 305, 355, 85),
              children: [
                bottomNavBar(context, 2),
              ]),
        ],
      ),
    );
  }
}
