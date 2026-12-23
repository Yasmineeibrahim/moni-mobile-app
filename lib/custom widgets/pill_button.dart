import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class PillButton extends StatelessWidget {
  final String label;
  final PillStyle style;
  final bool enabled;
  final IconData? icon;
  final IconData? trailing;
  final Color? iconColor;
  final Color? trailingColor;
  final double iconSize;
  final double gap;
  final double? width;
  final double height;
  final double fontSize;
  final FontWeight weight;
  final double pad;
  final bool spread;
  final double fill;
  final VoidCallback? onTap;

  const PillButton({
    super.key,
    required this.label,
    this.style = PillStyle.white,
    this.enabled = true,
    this.icon,
    this.trailing,
    this.iconColor,
    this.trailingColor,
    this.iconSize = 20,
    this.gap = 8,
    this.width = 338,
    this.height = 56,
    this.fontSize = 17,
    this.weight = FontWeight.w600,
    this.pad = 22,
    this.spread = false,
    this.fill = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final red = style == PillStyle.red;
    final tint = style == PillStyle.tint;
    final outline = style == PillStyle.outline;
    final live = red && enabled;
    final fg = red
        ? (enabled ? AppColors.white : AppColors.hint)
        : (tint || outline ? AppColors.redBright : AppColors.ink);
    final text = Text(label,
        maxLines: 1,
        softWrap: false,
        style: interStyle(fontSize, weight, fg, ls: -0.01));
    final row = Row(
      mainAxisSize: width == null ? MainAxisSize.min : MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: iconSize, color: iconColor ?? fg),
          SizedBox(width: gap),
        ],
        spread ? Expanded(child: text) : text,
        if (trailing != null) ...[
          SizedBox(width: gap),
          Icon(trailing,
              size: iconSize,
              color: trailingColor ??
                  (style == PillStyle.white ? AppColors.step : fg)),
        ],
      ],
    );
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: width,
        height: height,
        clipBehavior: Clip.antiAlias,
        padding: spread || width == null
            ? EdgeInsets.symmetric(horizontal: pad)
            : null,
        decoration: BoxDecoration(
          color: live
              ? null
              : red
                  ? AppColors.lightGrey
                  : tint
                      ? AppColors.tintFill
                      : AppColors.white,
          gradient: live ? AppColors.primaryGradient : null,
          border: red
              ? null
              : Border.all(
                  color: tint
                      ? AppColors.tintLine
                      : outline
                          ? AppColors.redBright
                          : AppColors.line,
                  width: outline ? 1.5 : 1,
                ),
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
