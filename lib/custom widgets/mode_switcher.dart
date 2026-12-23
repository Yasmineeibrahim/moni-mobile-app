import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/contol/screens/drive_screen.dart';
import 'package:moni_app/contol/screens/eyes_screen.dart';
import 'package:moni_app/contol/screens/nearby_screen.dart';
import 'package:moni_app/contol/screens/nudge_screen.dart';
import 'package:moni_app/core/services/navigation.dart';

class ModeSwitcher extends StatelessWidget {
  final int active;
  final double left;
  final double top;

  const ModeSwitcher(
      {super.key, required this.active, required this.left, required this.top});

  static const _icons = [
    Icons.sports_esports_outlined,
    Icons.open_with,
    Icons.fullscreen,
    Icons.document_scanner_outlined,
  ];

  static const _screens = [
    DriveScreen(),
    NudgeScreen(),
    EyesScreen(),
    NearbyScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      width: 108,
      height: 32,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
                color: AppColors.softShadow,
                blurRadius: 12,
                offset: Offset(0, 4)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (var i = 0; i < _icons.length; i++)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (i != active) replaceAll(context, _screens[i]);
                },
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color:
                        i == active ? AppColors.redBright : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(_icons[i],
                      size: 16,
                      color: i == active ? AppColors.white : AppColors.step),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
