import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/robot_pulse.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/custom widgets/pill_button.dart';
import 'package:moni_app/custom widgets/progress_bar.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/stat_column.dart';
import 'package:moni_app/custom widgets/title_header.dart';
import 'package:moni_app/scanning/cubits/scanning_cubit.dart';
import 'package:moni_app/scanning/screens/mapped_screen.dart';

class LiveMapScreen extends StatelessWidget {
  const LiveMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ScanningCubit>();
    final s = context.watch<ScanningCubit>().state;

    return ScreenFrame(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFFBE3E6), Color(0xFFFEFBFB), Color(0xFFF4F2F4)],
        stops: [0, 0.35, 1],
      ),
      backdrop: Image.asset(
        'lib/assets/images/Live Map/001_L_BG_Grid.png',
        fit: BoxFit.cover,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ScreenSection(
              portrait: Rect.fromLTWH(0, 55, 393, 165),
              landscape: Rect.fromLTWH(16, 4, 393, 165),
              children: [
                TitleHeader(
                    title: [TitlePart('Live map')],
                    subtitle: 'Mapping in progress.'),
              ]),
          ScreenSection(
              portrait: const Rect.fromLTWH(0, 212, 393, 330),
              landscape: const Rect.fromLTWH(436, 8, 410, 345),
              children: [
                const FigmaImage(
                    'Live Map/012_L_OB_Live_plan.png', 1, 215, 392, 346),
                RobotPulse(
                    center: const Offset(197.7, 440.7),
                    radius: 18,
                    active: !s.paused),
              ]),
          ScreenSection(
              portrait: const Rect.fromLTWH(20, 528, 355, 196),
              landscape: const Rect.fromLTWH(35, 148, 355, 150),
              children: [
                Positioned(
                  left: 29,
                  top: 537,
                  child: ProgressBar(
                    value: s.progress,
                    width: 274,
                    knob: 22,
                    knobBorder: 3,
                    glow: const BoxShadow(
                        color: AppColors.redShadow,
                        blurRadius: 8,
                        offset: Offset(0, 3)),
                    percent: 20,
                    gap: 23,
                    duration: const Duration(milliseconds: 900),
                  ),
                ),
                StatColumn(
                    centerX: 85,
                    icon: Icons.crop_free,
                    value: '${(s.progress * 100).round()}%',
                    label: 'Covered'),
                StatColumn(
                    centerX: 198,
                    icon: Icons.grid_view,
                    value: '${s.walls}',
                    label: 'Walls'),
                StatColumn(
                    centerX: 310,
                    icon: Icons.photo_camera_outlined,
                    value: '${s.photos}',
                    label: 'Photos'),
                Positioned(
                  left: 29,
                  top: 660,
                  child: PillButton(
                    label: s.paused ? 'Resume' : 'Pause',
                    icon: s.paused ? Icons.play_arrow_rounded : Icons.pause,
                    width: 163,
                    onTap: cubit.togglePause,
                  ),
                ),
                Positioned(
                  left: 204,
                  top: 660,
                  child: PillButton(
                    label: 'Wrap Up',
                    icon: Icons.check,
                    style: PillStyle.red,
                    width: 163,
                    onTap: () {
                      cubit.wrapUp();
                      Navigator.of(context)
                          .pushReplacement(fadeRoute(const MappedScreen()));
                    },
                  ),
                ),
              ]),
          const ScreenSection(
              portrait: Rect.fromLTWH(20, 738, 355, 85),
              landscape: Rect.fromLTWH(35, 300, 355, 85),
              children: [
                BottomNavBar(active: 2),
              ]),
        ],
      ),
    );
  }
}
