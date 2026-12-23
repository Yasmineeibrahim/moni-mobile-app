import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class WhiteOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  const WhiteOption(
      {super.key, required this.label, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 338,
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 22),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
                color: AppColors.softShadow,
                blurRadius: 20,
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
            const Icon(Icons.chevron_right, size: 24, color: AppColors.step),
          ],
        ),
      ),
    );
  }
}
