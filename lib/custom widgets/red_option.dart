import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class RedOption extends StatelessWidget {
  final String label;
  final IconData leading;
  final IconData trailing;
  final VoidCallback? onTap;
  const RedOption({
    super.key,
    required this.label,
    required this.leading,
    this.trailing = Icons.chevron_right,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 338,
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 22),
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
                color: AppColors.buttonShadow,
                blurRadius: 10,
                offset: Offset(0, 8)),
          ],
        ),
        child: Row(
          children: [
            Icon(leading, size: 24, color: AppColors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label,
                  style: interStyle(17, FontWeight.w600, AppColors.white,
                      ls: -0.01)),
            ),
            Icon(trailing, size: 24, color: AppColors.white),
          ],
        ),
      ),
    );
  }
}
