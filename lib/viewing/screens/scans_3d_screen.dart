import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/plan_image.dart';
import 'package:moni_app/custom widgets/scans_header.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/viewing/cubits/viewing_cubit.dart';

class Scans3dScreen extends StatelessWidget {
  const Scans3dScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<ViewingCubit>().state;

    return ScreenFrame(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFFBDEE1),
          Color(0xFFFEF6F7),
          Color(0xFFFFFFFF),
          Color(0xFFF3EFF2),
        ],
        stops: [0, 0.35, 0.6, 1],
      ),
      backdrop: Image.asset(
        'lib/assets/images/3D Scans/001_L_BG_Decor_clean.png',
        fit: BoxFit.cover,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ScreenSection(
            portrait: Rect.fromLTWH(0, 55, 393, 245),
            landscape: Rect.fromLTWH(10, 0, 393, 245),
            children: [ScansHeader(view: 1)],
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(20, 295, 355, 330),
            landscape: const Rect.fromLTWH(446, 0, 355, 300),
            children: [
              PlanImage(
                '3D Scans/019_L_OB_Scan_plan.png',
                left: 28,
                top: s.sheet ? 300 : 358,
                width: 337,
                height: 256,
                visible: !s.cleanMap,
                sway: true,
              ),
              PlanImage(
                '3D Scans Options/019_L_OB_Scan_plan.png',
                left: 30,
                top: s.sheet ? 354 : 402,
                width: 337,
                height: 168,
                visible: s.cleanMap,
                sway: true,
              ),
            ],
          ),
          const ScreenSection(
            portrait: Rect.fromLTWH(20, 738, 355, 85),
            landscape: Rect.fromLTWH(455, 305, 355, 85),
            children: [BottomNavBar(active: 2)],
          ),
        ],
      ),
    );
  }
}
