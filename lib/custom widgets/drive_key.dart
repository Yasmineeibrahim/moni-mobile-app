import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class DriveKey extends StatefulWidget {
  final double width;
  final double height;
  final Widget child;
  final bool red;
  final double radius;
  final VoidCallback? onTap;
  const DriveKey({
    super.key,
    required this.width,
    required this.height,
    required this.child,
    this.red = false,
    this.radius = 26,
    this.onTap,
  });

  @override
  State<DriveKey> createState() => _DriveKeyState();
}

class _DriveKeyState extends State<DriveKey> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _down = true),
      onTapUp: (_) => setState(() => _down = false),
      onTapCancel: () => setState(() => _down = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _down ? 0.95 : 1,
        duration: const Duration(milliseconds: 90),
        child: Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: widget.red
                  ? const [AppColors.redGlow, AppColors.redDark]
                  : const [AppColors.white, Color(0xFFF1F1F3)],
            ),
            border: widget.red ? null : Border.all(color: AppColors.line),
            borderRadius: BorderRadius.circular(widget.radius),
            boxShadow: [
              BoxShadow(
                color:
                    widget.red ? AppColors.redShadow : const Color(0x12000000),
                blurRadius: widget.red ? 18 : 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: widget.child,
        ),
      ),
    );
  }
}
