import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

/// The red pill button growing out of [from] (the button's own rect) until,
/// at [progress] 1, it covers the whole area. Its corners straighten as it
/// grows, and a brighter rim runs along its growing edge.
class HoldRevealPainter extends CustomPainter {
  HoldRevealPainter({required this.from, required this.progress});

  final Rect? from;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final start = from ??
        Rect.fromCenter(
            center: Offset(size.width / 2, size.height * 0.85),
            width: size.width * 0.86,
            height: 56);
    final full = Offset.zero & size;
    final e = Curves.easeInCubic.transform(progress.clamp(0.0, 1.0));
    final rect = Rect.lerp(start, full, e)!;
    final radius = (start.height / 2) * (1 - e);
    final shape = RRect.fromRectAndRadius(rect, Radius.circular(radius));

    canvas.drawRRect(
      shape,
      Paint()
        ..shader = const LinearGradient(
          colors: [AppColors.redBright, AppColors.redDeep],
        ).createShader(rect),
    );
    if (progress < 1) {
      canvas.drawRRect(
        shape.deflate(3),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6
          ..color =
              const Color(0xFFFF5A64).withValues(alpha: 0.45 * (1 - progress))
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
    }
  }

  @override
  bool shouldRepaint(HoldRevealPainter old) =>
      old.from != from || old.progress != progress;
}
