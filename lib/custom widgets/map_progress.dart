import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';

class MapProgress extends StatelessWidget {
  final double value;

  const MapProgress({super.key, required this.value});

  static const _left = 29.0;
  static const _top = 544.0;
  static const _width = 274.0;
  static const _knob = 22.0;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value.clamp(0.0, 1.0)),
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeOutCubic,
        builder: (context, v, _) => Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: _left,
              top: _top,
              width: _width,
              height: 8,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.track,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            Positioned(
              left: _left,
              top: _top,
              width: _width * v,
              height: 8,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: AppColors.stopGradient,
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: const [
                    BoxShadow(
                        color: AppColors.redShadow,
                        blurRadius: 8,
                        offset: Offset(0, 3)),
                  ],
                ),
              ),
            ),
            Positioned(
              left: _left + _width * v - _knob / 2,
              top: _top + 4 - _knob / 2,
              child: Container(
                width: _knob,
                height: _knob,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.redBright, width: 3),
                  boxShadow: const [
                    BoxShadow(
                        color: Color(0x33000000),
                        blurRadius: 6,
                        offset: Offset(0, 2)),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 326,
              top: 535,
              child: Text('${(v * 100).round()}%',
                  style: interStyle(20, FontWeight.w700, AppColors.ink,
                      line: 24, ls: -0.01)),
            ),
          ],
        ),
      ),
    );
  }
}
