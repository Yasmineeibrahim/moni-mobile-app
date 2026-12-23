import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class WhiteButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  const WhiteButton(
      {super.key, required this.label, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 338,
        height: 56,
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 26, color: AppColors.redBright),
            const SizedBox(width: 10),
            Text(label,
                style:
                    interStyle(17, FontWeight.w600, AppColors.ink, ls: -0.01)),
          ],
        ),
      ),
    );
  }
}
