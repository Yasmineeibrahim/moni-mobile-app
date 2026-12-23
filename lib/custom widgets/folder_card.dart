import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/animation/press_lift.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class FolderCard extends StatelessWidget {
  final double top;
  final double tab;
  final String title;
  final String value;
  final VoidCallback? onTap;
  final double left;
  final double width;

  const FolderCard({
    super.key,
    required this.top,
    required this.tab,
    required this.title,
    required this.value,
    this.onTap,
    this.left = 22,
    this.width = 348,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top - 14,
      width: width,
      height: 852 - top + 40,
      child: PressLift(
        onTap: onTap,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: tab,
              top: 0,
              width: 66,
              height: 18,
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFF03943), Color(0xFFC7121D)],
                  ),
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(8)),
                  boxShadow: [
                    BoxShadow(
                        color: AppColors.redBright.withValues(alpha: 0.35),
                        blurRadius: 10,
                        offset: const Offset(0, -1)),
                  ],
                ),
              ),
            ),
            Positioned.fill(
              top: 14,
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFFFEFEFF),
                      Color(0xFFF9F9FA),
                      Color(0xFFF1F1F3),
                    ],
                    stops: [0, 0.45, 1],
                  ),
                  border: Border.all(color: const Color(0xFFE4E4E9)),
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(24)),
                  boxShadow: const [
                    BoxShadow(
                        color: Color(0x16000000),
                        blurRadius: 22,
                        offset: Offset(0, -6)),
                  ],
                ),
              ),
            ),
            Positioned(
              left: tab,
              top: 13,
              width: 66,
              height: 4,
              child: const ColoredBox(color: Color(0xFFC7121D)),
            ),
            Positioned(
              left: 22,
              right: 19,
              top: 40,
              height: 25,
              child: Row(
                children: [
                  Expanded(
                    child: Text(title,
                        style: interStyle(21, FontWeight.w600, AppColors.ink,
                            line: 25, ls: -0.01)),
                  ),
                  Text(value,
                      style: interStyle(17, FontWeight.w400, AppColors.label,
                          line: 21)),
                  const SizedBox(width: 12),
                  const Icon(Icons.chevron_right_rounded,
                      size: 23, color: AppColors.muted),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
