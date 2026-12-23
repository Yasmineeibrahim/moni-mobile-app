import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class PillButton extends StatelessWidget {
  final String label;
  final bool red;
  final bool enabled;
  final IconData? icon;
  final IconData? trailing;
  final Color? iconColor;
  final double iconSize;
  final double gap;
  final double width;
  final double height;
  final bool spread;
  final double fill;
  final VoidCallback? onTap;

  const PillButton({
    super.key,
    required this.label,
    this.red = false,
    this.enabled = true,
    this.icon,
    this.trailing,
    this.iconColor,
    this.iconSize = 20,
    this.gap = 8,
    this.width = 338,
    this.height = 56,
    this.spread = false,
    this.fill = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final live = red && enabled;
    final fg =
        red ? (enabled ? AppColors.white : AppColors.hint) : AppColors.ink;
    final text =
        Text(label, style: interStyle(17, FontWeight.w600, fg, ls: -0.01));
    final row = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: iconSize, color: iconColor ?? fg),
          SizedBox(width: gap),
        ],
        spread ? Expanded(child: text) : text,
        if (trailing != null) ...[
          SizedBox(width: gap),
          Icon(trailing, size: iconSize, color: red ? fg : AppColors.step),
        ],
      ],
    );
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: width,
        height: height,
        clipBehavior: Clip.antiAlias,
        padding: spread ? const EdgeInsets.symmetric(horizontal: 22) : null,
        decoration: BoxDecoration(
          color: live ? null : (red ? AppColors.lightGrey : AppColors.white),
          gradient: live ? AppColors.primaryGradient : null,
          border: red ? null : Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(height / 2),
          boxShadow: [
            if (live)
              const BoxShadow(
                  color: AppColors.buttonShadow,
                  blurRadius: 10,
                  offset: Offset(0, 8)),
            if (!red)
              const BoxShadow(
                  color: AppColors.softShadow,
                  blurRadius: 20,
                  offset: Offset(0, 6)),
          ],
        ),
        child: fill <= 0
            ? row
            : Stack(
                alignment: Alignment.center,
                children: [
                  Positioned.fill(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: fill.clamp(0.0, 1.0),
                        heightFactor: 1,
                        child: const ColoredBox(color: Color(0x33FFFFFF)),
                      ),
                    ),
                  ),
                  row,
                ],
              ),
      ),
    );
  }
}
