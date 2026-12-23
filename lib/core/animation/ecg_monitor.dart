import 'package:flutter/material.dart';

import 'package:moni_app/painters/ecg_painter.dart';

class EcgMonitor extends StatefulWidget {
  final double left;
  final double top;
  final double width;
  final double height;
  final double dotX;

  const EcgMonitor({
    super.key,
    this.left = 29,
    this.top = 236,
    this.width = 337,
    this.height = 97,
    this.dotX = 241.5,
  });

  @override
  State<EcgMonitor> createState() => _EcgMonitorState();
}

class _EcgMonitorState extends State<EcgMonitor>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 860),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.left,
      top: widget.top,
      width: widget.width,
      height: widget.height,
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => CustomPaint(
            painter: EcgPainter(
              shift: EcgPainter.period * _c.value,
              dotX: widget.dotX,
            ),
          ),
        ),
      ),
    );
  }
}
