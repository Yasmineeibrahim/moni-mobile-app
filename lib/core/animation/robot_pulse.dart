import 'package:flutter/material.dart';

import 'package:moni_app/painters/pulse_painter.dart';

class RobotPulse extends StatefulWidget {
  final Offset center;
  final double radius;
  final bool active;

  const RobotPulse({
    super.key,
    required this.center,
    required this.radius,
    this.active = true,
  });

  @override
  State<RobotPulse> createState() => _RobotPulseState();
}

class _RobotPulseState extends State<RobotPulse>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1800));

  @override
  void initState() {
    super.initState();
    if (widget.active) _c.repeat();
  }

  @override
  void didUpdateWidget(RobotPulse old) {
    super.didUpdateWidget(old);
    if (widget.active && !_c.isAnimating) _c.repeat();
    if (!widget.active && _c.isAnimating) _c.stop();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = (widget.radius + 20) * 2;
    return Positioned(
      left: widget.center.dx - size / 2,
      top: widget.center.dy - size / 2,
      width: size,
      height: size,
      child: IgnorePointer(
        child: AnimatedOpacity(
          opacity: widget.active ? 1 : 0,
          duration: const Duration(milliseconds: 300),
          child: AnimatedBuilder(
            animation: _c,
            builder: (context, _) =>
                CustomPaint(painter: PulsePainter(_c.value, widget.radius)),
          ),
        ),
      ),
    );
  }
}
