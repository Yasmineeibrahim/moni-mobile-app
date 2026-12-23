import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/custom widgets/spinner_dot.dart';

class DotSpinner extends StatefulWidget {
  const DotSpinner({super.key});

  @override
  State<DotSpinner> createState() => _DotSpinnerState();
}

class _DotSpinnerState extends State<DotSpinner>
    with SingleTickerProviderStateMixin {
  static const _dotCount = 8;
  static const _dotSize = 16.0;
  static const _boxSize = 84.0;
  static const _radius = (_boxSize - _dotSize) / 2;

  late final AnimationController _spin = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 2000))
    ..repeat();

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _boxSize,
      height: _boxSize,
      child: AnimatedBuilder(
        animation: _spin,
        builder: (context, _) => Stack(
          children: [
            for (var i = 0; i < _dotCount; i++)
              Positioned(
                left: _radius +
                    _radius *
                        math.cos(-math.pi / 2 + i * 2 * math.pi / _dotCount),
                top: _radius +
                    _radius *
                        math.sin(-math.pi / 2 + i * 2 * math.pi / _dotCount),
                child: SpinnerDot(
                  angle: -math.pi / 2 + i * 2 * math.pi / _dotCount,
                  facing: math.cos(
                      2 * math.pi * _spin.value - i * 2 * math.pi / _dotCount),
                  size: _dotSize,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
