import 'dart:math' as math;

import 'package:flutter/material.dart';

class ModelSway extends StatefulWidget {
  final Widget child;

  const ModelSway({super.key, required this.child});

  @override
  State<ModelSway> createState() => _ModelSwayState();
}

class _ModelSwayState extends State<ModelSway>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 8),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        final a = 2 * math.pi * _c.value;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0015)
            ..translateByDouble(0, -5 * math.sin(a), 0, 1)
            ..rotateY(0.08 * math.sin(a))
            ..rotateX(0.03 * math.cos(a)),
          child: child,
        );
      },
    );
  }
}
