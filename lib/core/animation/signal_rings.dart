import 'package:flutter/material.dart';

import 'package:moni_app/painters/signal_rings_painter.dart';

class SignalRings extends StatefulWidget {
  const SignalRings({super.key});

  @override
  State<SignalRings> createState() => _SignalRingsState();
}

class _SignalRingsState extends State<SignalRings>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) =>
              CustomPaint(painter: SignalRingsPainter(_c.value)),
        ),
      ),
    );
  }
}
