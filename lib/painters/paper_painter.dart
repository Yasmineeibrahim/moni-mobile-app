import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class PaperPainter extends CustomPainter {
  final int variant;

  const PaperPainter(this.variant);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final page =
        RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(w * 0.04));
    canvas.drawRRect(
      page.shift(const Offset(0, 4)),
      Paint()
        ..color = const Color(0x22000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    canvas.drawRRect(
      page,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF0EFEF), Color(0xFFE6E5E6), Color(0xFFDCDBDD)],
        ).createShader(Offset.zero & size),
    );
    canvas.drawRRect(
      page,
      Paint()
        ..color = const Color(0xFFD2D1D4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    final m = w * 0.1;
    final red = Paint()..color = AppColors.redBright;
    final grey = Paint()..color = const Color(0xFFD9D9DE);
    final dark = Paint()..color = const Color(0xFF9A9AA2);

    canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(m, h * 0.07, w * 0.16, h * 0.03),
            const Radius.circular(2)),
        red);
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(m + w * 0.2, h * 0.07, w * 0.3, h * 0.03),
            const Radius.circular(2)),
        dark);

    final box = Rect.fromLTWH(m, h * 0.16, w - 2 * m, h * 0.34);
    canvas.drawRect(
        box,
        Paint()
          ..color = const Color(0xFFB9B9C1)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1);
    final rooms = variant.isEven ? 3 : 2;
    for (var i = 1; i < rooms; i++) {
      final x = box.left + box.width * i / rooms;
      canvas.drawLine(Offset(x, box.top), Offset(x, box.bottom),
          Paint()..color = const Color(0xFFB9B9C1));
    }
    canvas.drawLine(
        Offset(box.left, box.top + box.height * 0.55),
        Offset(box.right, box.top + box.height * 0.55),
        Paint()..color = const Color(0xFFB9B9C1));

    for (var i = 0; i < 5; i++) {
      final y = h * 0.57 + i * h * 0.065;
      final len =
          (i == 4 ? 0.35 : 0.55 + 0.1 * ((i + variant) % 3)) * (w - 2 * m);
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(m, y, len, h * 0.022), const Radius.circular(2)),
          grey);
    }

    final base = h * 0.92;
    final bw = w * 0.045;
    const heights = [0.05, 0.08, 0.065, 0.11];
    for (var i = 0; i < heights.length; i++) {
      final bh = h * heights[(i + variant) % heights.length];
      canvas.drawRect(
          Rect.fromLTWH(w - m - (4 - i) * bw * 1.5, base - bh, bw, bh), red);
    }
  }

  @override
  bool shouldRepaint(PaperPainter old) => old.variant != variant;
}
