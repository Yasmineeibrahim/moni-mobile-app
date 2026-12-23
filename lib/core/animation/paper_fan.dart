import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/painters/paper_painter.dart';

class PaperFan extends StatefulWidget {
  final String file;
  final double left;
  final double top;
  final double size;

  const PaperFan({
    super.key,
    required this.file,
    required this.left,
    required this.top,
    required this.size,
  });

  @override
  State<PaperFan> createState() => _PaperFanState();
}

class _PaperFanState extends State<PaperFan>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 5200),
  )..repeat();

  static const _open = Interval(0.12, 0.42, curve: Curves.easeOutBack);
  static const _close = Interval(0.68, 0.94, curve: Curves.easeInOutCubic);

  static const _sheets = [
    (-1.0, 2.0),
    (1.0, 2.0),
    (-1.0, 1.0),
    (1.0, 1.0),
  ];

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    final pw = s * 0.5;
    final ph = s * 0.64;
    return Positioned(
      left: widget.left,
      top: widget.top,
      width: s,
      height: s,
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) {
            final t = _c.value;
            final spread = _open.transform(t) - _close.transform(t);
            final bob = -4 * math.sin(2 * math.pi * t);
            return Transform.translate(
              offset: Offset(0, bob),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  for (var i = 0; i < _sheets.length; i++)
                    Positioned(
                      left: (s - pw) / 2,
                      top: (s - ph) / 2 + s * 0.02,
                      width: pw,
                      height: ph,
                      child: Opacity(
                        opacity: (spread * 3).clamp(0.0, 1.0),
                        child: Transform(
                          alignment: Alignment.bottomCenter,
                          transform: Matrix4.identity()
                            ..translateByDouble(
                                _sheets[i].$1 *
                                    s *
                                    0.2 *
                                    _sheets[i].$2 *
                                    spread,
                                -s * 0.03 * _sheets[i].$2 * spread,
                                0,
                                1)
                            ..rotateZ(
                                _sheets[i].$1 * 0.16 * _sheets[i].$2 * spread)
                            ..scaleByDouble(
                                0.9 + 0.1 * spread, 0.9 + 0.1 * spread, 1, 1),
                          child: CustomPaint(painter: PaperPainter(i)),
                        ),
                      ),
                    ),
                  Positioned.fill(
                    child: Image.asset(
                      'lib/assets/images/${widget.file}',
                      fit: BoxFit.fill,
                      filterQuality: FilterQuality.high,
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
