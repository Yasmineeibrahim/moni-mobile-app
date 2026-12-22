import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/contol/cubits/control_cubit.dart';
import 'package:moni_app/custom widgets/bottom_nav_bar.dart';

// ---------------------------------------------------------------------------
// Screen 16: Drive   (Figma: "iPhone 14 & 15 Pro - 16")
// ---------------------------------------------------------------------------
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
      [DriveCommand.forwardLeft, DriveCommand.forward, DriveCommand.forwardRight],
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
              ? PadButton(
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
                      // Diamond, as in the Figma STOP key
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
                          style: inter(16, FontWeight.w700, AppColors.white,
                              ls: 0.06)),
                    ],
                  ),
                )
              : PadButton(
                  width: 104,
                  height: 112,
                  onTap: () => cubit.drive(commands[r][c]),
                  child: Icon(icon, size: 40, color: AppColors.ink),
                ),
        ));
      }
    }

    return PhoneCanvas(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFF1F1F3), Colors.white],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          art('Drive/001_L_BG_Rings.png', 0, 0, 393, 852),
          ...screenHeader(context, const [Seg('Drive')], 'Take manual control.'),
          modeSwitch(context, 0, left: 269, top: 189),
          ...keys,
          Positioned(
            left: 29,
            top: 617,
            child: PadButton(
              width: 163,
              height: 90,
              onTap: () => cubit.drive(DriveCommand.rotateLeft),
              child:
                  const Icon(Icons.replay, size: 42, color: AppColors.ink),
            ),
          ),
          Positioned(
            left: 204,
            top: 617,
            child: PadButton(
              width: 163,
              height: 90,
              onTap: () => cubit.drive(DriveCommand.rotateRight),
              child:
                  const Icon(Icons.refresh, size: 42, color: AppColors.ink),
            ),
          ),
          bottomNavBar(context, 1),
        ],
      ),
    );
  }
}
