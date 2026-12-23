import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/core/animation/robot_pulse.dart';
import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/circle_button.dart';
import 'package:moni_app/custom widgets/pill_button.dart';
import 'package:moni_app/custom widgets/plan_image.dart';
import 'package:moni_app/custom widgets/saved_spaces.dart';
import 'package:moni_app/custom widgets/scans_title.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/segment_switch.dart';
import 'package:moni_app/custom widgets/title_header.dart';
import 'package:moni_app/viewing/cubits/viewing_cubit.dart';
import 'package:moni_app/viewing/screens/scans_2d_options_screen.dart';

class Scans2dScreen extends StatelessWidget {
  const Scans2dScreen({super.key});

  static const _chipLeft = 211.0;
  static const _chipWidth = 155.0;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ViewingCubit>();
    final s = context.watch<ViewingCubit>().state;

    return ScreenFrame(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFFFFFFF), Color(0xFFF7F6F7)],
      ),
      backdrop: Image.asset(
        'lib/assets/images/2D Scans/001_L_BG_Decor_clean.png',
        fit: BoxFit.cover,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ScreenSection(
            portrait: const Rect.fromLTWH(0, 55, 393, 245),
            landscape: const Rect.fromLTWH(10, 0, 393, 245),
            children: [
              const TitleHeader(),
              const ScansTitle(ghost: '2D'),
              Positioned(
                left: _chipLeft,
                top: 121,
                child: PillButton(
                  label: 'Live',
                  icon: Icons.circle,
                  iconSize: 9,
                  style: s.live ? PillStyle.tint : PillStyle.white,
                  width: _chipWidth,
                  height: 36,
                  fontSize: 15,
                  weight: FontWeight.w500,
                  pad: 14,
                  spread: true,
                  onTap: cubit.toggleLive,
                ),
              ),
              Positioned(
                left: _chipLeft,
                top: 167,
                child: PillButton(
                  label: 'Walls',
                  icon: Icons.view_in_ar_outlined,
                  iconSize: 18,
                  style: s.walls ? PillStyle.tint : PillStyle.white,
                  width: _chipWidth,
                  height: 36,
                  fontSize: 15,
                  weight: FontWeight.w500,
                  pad: 12,
                  spread: true,
                  onTap: cubit.toggleWalls,
                ),
              ),
              Positioned(
                left: _chipLeft,
                top: 213,
                child: PillButton(
                  label: 'Clean Map',
                  icon: Icons.visibility_off_outlined,
                  iconSize: 18,
                  style: s.cleanMap ? PillStyle.tint : PillStyle.white,
                  width: _chipWidth,
                  height: 36,
                  fontSize: 15,
                  weight: FontWeight.w500,
                  pad: 12,
                  spread: true,
                  onTap: cubit.toggleCleanMap,
                ),
              ),
              Positioned(
                left: _chipLeft,
                top: 259,
                child: PillButton(
                  label: 'Calibrate laser',
                  icon: Icons.gps_fixed,
                  iconSize: 18,
                  style: PillStyle.outline,
                  width: _chipWidth,
                  height: 37,
                  fontSize: 15,
                  weight: FontWeight.w500,
                  pad: 12,
                  spread: true,
                  onTap: cubit.calibrate,
                ),
              ),
              SegmentSwitch(
                left: 21,
                top: 253,
                width: 124,
                height: 40,
                labels: const ['2D', '3D'],
                icons: const [null, Icons.view_in_ar_outlined],
                index: 0,
                fontSize: 15,
                onChanged: (i) {
                  if (i == 1) {
                    debugPrint('3D view pressed (screen not built yet)');
                  }
                },
              ),
              Positioned(
                left: 151,
                top: 256,
                child: CircleButton(
                  icon: Icons.more_horiz,
                  size: 32,
                  onTap: () {
                    cubit.openSheet();
                    Navigator.of(context)
                        .push(sheetRoute(const Scans2dOptionsScreen()))
                        .then((_) => cubit.closeSheet());
                  },
                ),
              ),
            ],
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(0, 300, 393, 80),
            landscape: const Rect.fromLTWH(10, 250, 393, 80),
            children: [
              SavedSpaces(
                rooms: ViewingCubit.rooms,
                selected: s.room,
                visible: !s.sheet,
                onPick: cubit.pickRoom,
              ),
            ],
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(25, 295, 345, 355),
            landscape: const Rect.fromLTWH(446, 0, 340, 300),
            children: [
              PlanImage(
                '2D Scans/024_L_OB_Scan_plan.png',
                left: 30,
                top: s.sheet ? 300 : 392,
                width: 337,
                height: 256,
                visible: !s.cleanMap,
              ),
              PlanImage(
                '2D Scans Options/019_L_OB_Scan_plan.png',
                left: 30,
                top: s.sheet ? 322 : 420,
                width: 337,
                height: 200,
                visible: s.cleanMap,
              ),
              RobotPulse(
                center: const Offset(197, 532),
                radius: 18,
                active: s.live && !s.cleanMap && !s.sheet,
              ),
            ],
          ),
          ScreenSection(
            portrait: const Rect.fromLTWH(20, 650, 355, 80),
            landscape: const Rect.fromLTWH(28, 322, 355, 70),
            children: [
              Positioned(
                left: 30,
                top: 660,
                child: PillButton(
                  label: 'Send Here',
                  icon: Icons.near_me_outlined,
                  iconSize: 22,
                  style: PillStyle.red,
                  width: 183,
                  onTap: cubit.sendHere,
                ),
              ),
              Positioned(
                left: 228,
                top: 660,
                child: PillButton(
                  label: 'Save Spot',
                  icon: Icons.bookmark_border,
                  iconSize: 22,
                  width: 137,
                  onTap: cubit.saveSpot,
                ),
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
