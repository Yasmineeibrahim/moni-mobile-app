import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/contol/cubits/control_cubit.dart';
import 'package:moni_app/contol/cubits/drive_command.dart';
import 'package:moni_app/core/animation/ripple_rings.dart';
import 'package:moni_app/core/models/title_part.dart';
import 'package:moni_app/core/services/navigation.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/figma_image.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';
import 'package:moni_app/custom widgets/screen_section.dart';
import 'package:moni_app/custom widgets/mode_switcher.dart';
import 'package:moni_app/custom widgets/drive_key.dart';
import 'package:moni_app/custom widgets/screen_frame.dart';
import 'package:moni_app/custom widgets/title_header.dart';

class DriveScreen extends StatelessWidget {
  const DriveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ControlCubit>();
    const colLeft = [29.0, 146.0, 263.0];
    const rowTop = [245.0, 369.0, 493.0];
    const List<List<IconData?>> arrows = [
      [Icons.north_west, Icons.north, Icons.north_east],
      [Icons.west, null, Icons.east],
      [Icons.south_west, Icons.south, Icons.south_east],
    ];
    const commands = [
      [
        DriveCommand.forwardLeft,
        DriveCommand.forward,
        DriveCommand.forwardRight
      ],
      [DriveCommand.left, DriveCommand.stop, DriveCommand.right],
      [DriveCommand.backLeft, DriveCommand.back, DriveCommand.backRight],
    ];

    final keys = <Widget>[];
    for (var r = 0; r < 3; r++) {
      for (var c = 0; c < 3; c++) {
        final icon = arrows[r][c];
        keys.add(Positioned(
          left: colLeft[c],
          top: rowTop[r],
          child: icon == null
              ? DriveKey(
                  width: 104,
                  height: 112,
                  red: true,
                  onTap: () {
                    cubit.drive(DriveCommand.stop);
                    openOnHold(context);
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Transform.rotate(
                        angle: math.pi / 4,
                        child: Container(
                          width: 15,
                          height: 15,
                          decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(2)),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text('STOP',
                          style: interStyle(
                              16, FontWeight.w700, AppColors.white,
                              ls: 0.06)),
                    ],
                  ),
                )
              : DriveKey(
                  width: 104,
                  height: 112,
                  onTap: () => cubit.drive(commands[r][c]),
                  child: Icon(icon, size: 40, color: AppColors.ink),
                ),
        ));
      }
    }

    return ScreenFrame(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFF1F1F3), Colors.white],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ScreenSection(
              portrait: Rect.fromLTWH(20, 238, 355, 375),
              landscape: Rect.fromLTWH(426, 0, 426, 393),
              clip: true,
              feather: 0.06,
              children: [
                FigmaImage('Drive/001_L_BG_Rings.png', 0, 0, 393, 852),
                const Positioned.fill(
                  child: RippleRings(
                    center: Offset(197.6, 427.9),
                    minRadius: 70,
                    maxRadius: 270,
                    color: AppColors.redBright,
                    maxOpacity: 0.28,
                    duration: Duration(seconds: 7),
                  ),
                ),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(0, 55, 393, 170),
              landscape: Rect.fromLTWH(16, 6, 393, 170),
              children: [
                TitleHeader(
                    title: const [TitlePart('Drive')],
                    subtitle: 'Take manual control.'),
                const ModeSwitcher(active: 0, left: 269, top: 189),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(20, 238, 355, 375),
              landscape: Rect.fromLTWH(426, 0, 426, 393),
              children: [
                ...keys,
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(20, 610, 355, 104),
              landscape: Rect.fromLTWH(35, 184, 355, 104),
              children: [
                Positioned(
                  left: 29,
                  top: 617,
                  child: DriveKey(
                    width: 163,
                    height: 90,
                    onTap: () => cubit.drive(DriveCommand.rotateLeft),
                    child: const Icon(Icons.replay,
                        size: 42, color: AppColors.ink),
                  ),
                ),
                Positioned(
                  left: 204,
                  top: 617,
                  child: DriveKey(
                    width: 163,
                    height: 90,
                    onTap: () => cubit.drive(DriveCommand.rotateRight),
                    child: const Icon(Icons.refresh,
                        size: 42, color: AppColors.ink),
                  ),
                ),
              ]),
          ScreenSection(
              portrait: Rect.fromLTWH(20, 738, 355, 85),
              landscape: Rect.fromLTWH(35, 302, 355, 85),
              children: [
                const BottomNavBar(active: 1),
              ]),
        ],
      ),
    );
  }
}
