import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class ScanAreaPainter extends CustomPainter {
  const ScanAreaPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(1, size.height - 1)
      ..lineTo(1, 1)
      ..arcToPoint(Offset(size.width - 1, size.height - 1),
          radius: Radius.circular(size.width - 2))
      ..close();
    canvas.drawPath(
        path, Paint()..color = AppColors.redBright.withValues(alpha: 0.25));
    canvas.drawPath(
        path,
        Paint()
          ..color = AppColors.redBright
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6
          ..strokeJoin = StrokeJoin.round);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
