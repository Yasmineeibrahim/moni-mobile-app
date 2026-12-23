import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class RedButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool arrow;
  final IconData? leading;

  const RedButton({
    super.key,
    required this.label,
    this.onTap,
    this.arrow = true,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final fg = enabled ? AppColors.white : AppColors.hint;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 338,
        height: 56,
        decoration: BoxDecoration(
          gradient: enabled ? AppColors.primaryGradient : null,
          color: enabled ? null : AppColors.lightGrey,
          borderRadius: BorderRadius.circular(28),
          boxShadow: enabled
              ? const [
                  BoxShadow(
                    color: AppColors.buttonShadow,
                    blurRadius: 10,
                    offset: Offset(0, 8),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leading != null) ...[
              Icon(leading, size: 20, color: fg),
              const SizedBox(width: 8),
            ],
            Text(label, style: interStyle(17, FontWeight.w600, fg, ls: -0.01)),
            if (arrow) ...[
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward, size: 20, color: fg),
            ],
          ],
        ),
      ),
    );
  }
}
