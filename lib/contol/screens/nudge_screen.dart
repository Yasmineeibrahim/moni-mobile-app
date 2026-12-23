import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/contol/cubits/control_cubit.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/custom widgets/mode_switcher.dart';
import 'package:moni_app/custom widgets/nudge_column.dart';
import 'package:moni_app/custom widgets/nudge_dial.dart';
import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/custom widgets/pill_button.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/title_header.dart';
import 'package:moni_app/custom widgets/value_sheet.dart';

class NudgeScreen extends StatelessWidget {
  const NudgeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ControlCubit>();
    final s = context.watch<ControlCubit>().state;

    return ScreenFrame(
      gradient: AppColors.lightScreen,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ScreenSection(
              portrait: Rect.fromLTWH(40, 226, 313, 300),
              landscape: Rect.fromLTWH(476, 0, 313, 300),
              clip: true,
              feather: 0.06,
              children: [
                FigmaImage('Nudge/001_L_BG_Glow_clean.png', 0, 0, 393, 852),
              ]),
          const ScreenSection(
              portrait: Rect.fromLTWH(0, 55, 393, 165),
              landscape: Rect.fromLTWH(16, 4, 393, 165),
              children: [
                TitleHeader(
                    title: [TitlePart('Nudge')],
                    subtitle: 'Small moves, exact distance.'),
                ModeSwitcher(active: 1, left: 260, top: 143),
              ]),
          ScreenSection(
              portrait: const Rect.fromLTWH(40, 226, 313, 300),
              landscape: const Rect.fromLTWH(476, 0, 313, 300),
              children: [
                NudgeDial(state: s, onAngle: cubit.setAngle),
              ]),
          ScreenSection(
              portrait: const Rect.fromLTWH(20, 545, 355, 180),
              landscape: const Rect.fromLTWH(35, 175, 355, 180),
              children: [
                NudgeColumn(
                  left: 29,
                  label: 'Distance',
                  value: s.distanceText,
                  fraction: s.distanceFraction,
                  onChanged: cubit.setDistanceFraction,
                  onEdit: () => ValueSheet.open(context),
                ),
                NudgeColumn(
                  left: 146,
                  label: 'Angle',
                  value: s.angleText,
                  fraction: s.angleFraction,
                  onChanged: cubit.setAngleFraction,
                  onEdit: () => ValueSheet.open(context, focus: 1),
                ),
                NudgeColumn(
                  left: 263,
                  label: 'Speed',
                  value: s.speedText,
                  fraction: s.speedFraction,
                  onChanged: cubit.setSpeedFraction,
                  onEdit: () => ValueSheet.open(context, focus: 2),
                ),
                Positioned(
                  left: 29,
                  top: 661,
                  child: PillButton(
                    label: 'Move',
                    style: PillStyle.red,
                    icon: Icons.arrow_upward,
                    onTap: cubit.move,
                  ),
                ),
              ]),
          const ScreenSection(
              portrait: Rect.fromLTWH(20, 738, 355, 85),
              landscape: Rect.fromLTWH(461, 305, 355, 85),
              children: [
                BottomNavBar(active: 1),
              ]),
        ],
      ),
    );
  }
}
