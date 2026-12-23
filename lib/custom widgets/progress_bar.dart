import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class ProgressBar extends StatelessWidget {
  final double value;
  final double width;
  final double thickness;
  final Color track;
  final Gradient fill;
  final BoxShadow? glow;
  final double? knob;
  final double knobBorder;
  final double? percent;
  final double gap;
  final Duration duration;

  const ProgressBar({
    super.key,
    required this.value,
    required this.width,
    this.thickness = 8,
    this.track = AppColors.track,
    this.fill = AppColors.stopGradient,
    this.glow,
    this.knob,
    this.knobBorder = 2,
    this.percent,
    this.gap = 16,
    this.duration = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    final k = knob ?? 0;
    final h = math.max(k, thickness);
    final barTop = (h - thickness) / 2;
    final round = BorderRadius.circular(thickness / 2);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value.clamp(0.0, 1.0)),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, v, _) {
        final x = v * (width - k);
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: width,
              height: h,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    left: 0,
                    top: barTop,
                    width: width,
                    height: thickness,
                    child: DecoratedBox(
                      decoration:
                          BoxDecoration(color: track, borderRadius: round),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: barTop,
                    width: x + k / 2,
                    height: thickness,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: fill,
                        borderRadius: round,
                        boxShadow: glow == null ? null : [glow!],
                      ),
                    ),
                  ),
                  if (knob != null)
                    Positioned(
                      left: x,
                      top: 0,
                      child: Container(
                        width: k,
                        height: k,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: AppColors.redBright, width: knobBorder),
                          boxShadow: const [
                            BoxShadow(
                                color: Color(0x33000000),
                                blurRadius: 6,
                                offset: Offset(0, 2)),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (percent != null) ...[
              SizedBox(width: gap),
              Text('${(v * 100).round()}%',
                  maxLines: 1,
                  softWrap: false,
                  style: interStyle(percent!, FontWeight.w700, AppColors.ink,
                      ls: -0.01)),
            ],
          ],
        );
      },
    );
  }
}
