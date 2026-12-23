import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class WhiteCard extends StatelessWidget {
  final double left;
  final double top;
  final double width;
  final double? height;
  final Widget child;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final Color? border;
  final BoxShadow shadow;
  final VoidCallback? onTap;

  const WhiteCard({
    super.key,
    required this.left,
    required this.top,
    required this.width,
    this.height,
    required this.child,
    this.radius = 22,
    this.padding,
    this.border = AppColors.cardBorder,
    this.shadow = const BoxShadow(
        color: AppColors.cardShadow, blurRadius: 24, offset: Offset(0, 8)),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      width: width,
      height: height,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          clipBehavior: Clip.antiAlias,
          padding: padding,
          decoration: BoxDecoration(
            color: AppColors.white,
            border: border == null ? null : Border.all(color: border!),
            borderRadius: BorderRadius.circular(radius),
            boxShadow: [shadow],
          ),
          child: child,
        ),
      ),
    );
  }
}
