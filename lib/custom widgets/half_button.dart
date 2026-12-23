import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class HalfButton extends StatelessWidget {
  final double left;
  final String label;
  final IconData icon;
  final bool red;
  final VoidCallback? onTap;

  const HalfButton({
    super.key,
    required this.left,
    required this.label,
    required this.icon,
    this.red = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final fg = red ? AppColors.white : AppColors.ink;
    return Positioned(
      left: left,
      top: 660,
      width: 163,
      height: 56,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: red ? null : AppColors.white,
            gradient: red ? AppColors.primaryGradient : null,
            border: red ? null : Border.all(color: AppColors.line),
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              red
                  ? const BoxShadow(
                      color: AppColors.buttonShadow,
                      blurRadius: 14,
                      offset: Offset(0, 8))
                  : const BoxShadow(
                      color: AppColors.softShadow,
                      blurRadius: 20,
                      offset: Offset(0, 6)),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20, color: fg),
              const SizedBox(width: 8),
              Text(label,
                  style: interStyle(17, FontWeight.w600, fg, ls: -0.01)),
            ],
          ),
        ),
      ),
    );
  }
}
