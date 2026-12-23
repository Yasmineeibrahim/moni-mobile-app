import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class HomeCard extends StatelessWidget {
  final double left;
  final double top;
  final double width;
  final double height;
  final Widget child;
  final double radius;
  final VoidCallback? onTap;

  const HomeCard({
    super.key,
    required this.left,
    required this.top,
    required this.width,
    required this.height,
    required this.child,
    this.radius = 22,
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
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(color: AppColors.cardBorder),
            borderRadius: BorderRadius.circular(radius),
            boxShadow: const [
              BoxShadow(
                  color: AppColors.cardShadow,
                  blurRadius: 24,
                  offset: Offset(0, 8)),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}
