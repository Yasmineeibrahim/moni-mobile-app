import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/painters/hold_reveal_painter.dart';

class HoldOverlay extends StatelessWidget {
  final Animation<double> hold;
  final Animation<double> settle;
  final Rect? Function() buttonRect;

  const HoldOverlay({
    super.key,
    required this.hold,
    required this.settle,
    required this.buttonRect,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: Listenable.merge([hold, settle]),
          builder: (context, _) {
            final back = Curves.easeInOutCubic
                .transform(const Interval(0.3, 1).transform(settle.value));
            final progress = hold.value * (1 - back);
            if (progress <= 0) return const SizedBox.shrink();
            final label = settle.value > 0 ? 'Scan started' : 'Keep holding…';
            final textOpacity =
                ((progress - 0.35) / 0.35).clamp(0.0, 1.0).toDouble();
            return Material(
              type: MaterialType.transparency,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CustomPaint(
                    painter: HoldRevealPainter(
                        from: buttonRect(), progress: progress),
                  ),
                  Center(
                    child: Opacity(
                      opacity: textOpacity,
                      child: Text(label,
                          style: interStyle(
                              26, FontWeight.w700, AppColors.white,
                              ls: -0.02)),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
