import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class TextLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool red;

  const TextLink(this.label,
      {super.key, required this.onTap, this.red = false});

  @override
  Widget build(BuildContext context) {
    final style = red
        ? interStyle(16, FontWeight.w600, AppColors.redBright).copyWith(
            decoration: TextDecoration.underline,
            decorationColor: AppColors.redBright,
          )
        : interStyle(16, FontWeight.w500, AppColors.ink);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(label, style: style),
      ),
    );
  }
}
