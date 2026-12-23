import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/custom widgets/pill_button.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/title_header.dart';
import 'package:moni_app/custom widgets/toggle_row.dart';
import 'package:moni_app/scanning/cubits/scanning_cubit.dart';
import 'package:moni_app/scanning/screens/scan_screen.dart';

class DrawZoneScreen extends StatelessWidget {
  const DrawZoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ScanningCubit>();
    final s = context.watch<ScanningCubit>().state;
    return ScreenFrame(
      gradient: AppColors.lightScreen,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ScreenSection(
              portrait: Rect.fromLTWH(0, 212, 393, 350),
              landscape: Rect.fromLTWH(0, 0, 426, 300),
              clip: true,
              feather: 0.06,
              children: [
                FigmaImage('Draw Zone/001_L_BG_Glow.png', 0, 0, 393, 852),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(0, 55, 393, 170),
              landscape: Rect.fromLTWH(426, 0, 393, 170),
              children: [
                TitleHeader(title: const [
                  TitlePart('Draw '),
                  TitlePart('Zone', red: true)
                ], subtitle: 'Tap the corners.'),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(0, 212, 393, 350),
              landscape: Rect.fromLTWH(0, 0, 426, 300),
              children: [
                FigmaImage(
                    'Draw Zone/012_L_OB_Plan_card.png', 0.7, 217, 392, 340),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(20, 525, 355, 205),
              landscape: Rect.fromLTWH(445, 178, 355, 205),
              children: [
                ToggleRow(
                    top: 531,
                    icon: Icons.view_in_ar_outlined,
                    label: 'Capture in 3D',
                    value: s.captureIn3D,
                    onChanged: cubit.setCaptureIn3D),
                ToggleRow(
                    top: 593,
                    icon: Icons.keyboard_return,
                    label: 'Come Back After',
                    value: s.comeBackAfter,
                    onChanged: cubit.setComeBackAfter),
                Positioned(
                  left: 29,
                  top: 658,
                  child: PillButton(
                    label: 'Begin',
                    style: PillStyle.red,
                    spread: true,
                    icon: Icons.play_arrow_outlined,
                    iconSize: 24,
                    gap: 12,
                    trailing: Icons.arrow_forward,
                    onTap: () => Navigator.of(context)
                        .push(fadeRoute(const ScanScreen())),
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
