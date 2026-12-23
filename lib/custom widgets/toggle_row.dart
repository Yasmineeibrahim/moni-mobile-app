import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/red_switch.dart';

class ToggleRow extends StatelessWidget {
  final double top;
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const ToggleRow({
    super.key,
    required this.top,
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 29,
      top: top,
      width: 338,
      height: 52,
      child: Container(
        padding: const EdgeInsets.only(left: 18, right: 14),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
                color: AppColors.cardShadow,
                blurRadius: 18,
                offset: Offset(0, 6)),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 24, color: AppColors.redBright),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label,
                  style: interStyle(17, FontWeight.w600, AppColors.ink,
                      ls: -0.01)),
            ),
            Transform.scale(
              scale: 0.85,
              child: RedSwitch(value: value, onChanged: onChanged),
            ),
          ],
        ),
      ),
    );
  }
}
