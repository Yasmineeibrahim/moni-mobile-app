import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class CircleButton extends StatelessWidget {
  final IconData icon;
  final double size;
  final double iconSize;
  final VoidCallback? onTap;

  const CircleButton({
    super.key,
    required this.icon,
    this.size = 36,
    this.iconSize = 20,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
                color: Color(0x26000000), blurRadius: 12, offset: Offset(0, 4)),
          ],
        ),
        child: Icon(icon, size: iconSize, color: AppColors.ink),
      ),
    );
  }
}
