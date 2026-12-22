import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/canvas_zone.dart';
import 'package:moni_app/scanning/cubits/scanning_cubit.dart';
import 'package:moni_app/scanning/screens/scan_screen.dart';

// ---------------------------------------------------------------------------
// Screen 21: Draw Zone   (Figma: "iPhone 14 & 15 Pro - 21")
// ---------------------------------------------------------------------------
class DrawZoneScreen extends StatelessWidget {
  const DrawZoneScreen({super.key});

  Widget _toggleCard(double top, IconData icon, String label, bool value,
      ValueChanged<bool> onChanged) {
    return Positioned(
      left: 29,
      top: top,
      width: 338,
      height: 52,
      child: Container(
        padding: const EdgeInsets.only(left: 18, right: 14),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
                color: AppColors.cardShadow,
                blurRadius: 18,
                offset: Offset(0, 6)),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 24, color: AppColors.redBright),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label,
                  style: inter(17, FontWeight.w600, AppColors.ink, ls: -0.01)),
            ),
            Transform.scale(
              scale: 0.85,
              child: AppToggle(value: value, onChanged: onChanged),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ScanningCubit>();
    final s = context.watch<ScanningCubit>().state;
    return PhoneCanvas(
      gradient: AppColors.lightScreen,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CanvasZone(
              portrait: Rect.fromLTWH(0, 212, 393, 350),
              landscape: Rect.fromLTWH(0, 0, 426, 300),
              clip: true,
              feather: 0.06,
              children: [
                art('Draw Zone/001_L_BG_Glow.png', 0, 0, 393, 852),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(0, 55, 393, 170),
              landscape: Rect.fromLTWH(426, 0, 393, 170),
              children: [
                ...screenHeader(
                    context,
                    const [Seg('Draw '), Seg('Zone', red: true)],
                    'Tap the corners.'),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(0, 212, 393, 350),
              landscape: Rect.fromLTWH(0, 0, 426, 300),
              children: [
                // Plan card (Figma: x 29, y 232, 338 x 284); the export adds its shadow.
                art('Draw Zone/012_L_OB_Plan_card.png', 0.7, 217, 392, 340),
              ]),
          CanvasZone(
              portrait: Rect.fromLTWH(20, 525, 355, 205),
              landscape: Rect.fromLTWH(445, 178, 355, 205),
              children: [
                _toggleCard(531, Icons.view_in_ar_outlined, 'Capture in 3D',
                    s.captureIn3D, cubit.setCaptureIn3D),
                _toggleCard(593, Icons.keyboard_return, 'Come Back After',
                    s.comeBackAfter, cubit.setComeBackAfter),
                Positioned(
                  left: 29,
                  top: 658,
                  child: WideActionButton(
                    label: 'Begin',
                    leading: Icons.play_arrow_outlined,
                    trailing: Icons.arrow_forward,
                    onTap: () => Navigator.of(context)
                        .push(fadeRoute(const ScanScreen())),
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
