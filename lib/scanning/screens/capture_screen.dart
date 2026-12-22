import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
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
          art('Capture/001_L_BG_Rings.png', 0, 0, 393, 852),
          artW('Capture/012_L_OB_3D_model.png', 0, 232, 393),
          ...screenHeader(
              context, const [Seg('Capture')], 'What should MONI capture?'),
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
              onTap: () => _choose(
                  context, CaptureMode.coverEverything, const ScanScreen()),
            ),
          ),
          Positioned(
            left: 29,
            top: 671,
            child: OptionRow(
              label: 'Go Straight',
              icon: Icons.north_east,
              onTap: () =>
                  _choose(context, CaptureMode.goStraight, const ScanScreen()),
            ),
          ),
          bottomNavBar(context, 2),
        ],
      ),
    );
  }
}
