import 'dart:math' as math;

import 'package:flutter/material.dart';

class HoverImage extends StatefulWidget {
  final String file;
  final String shadow;
  final Rect image;
  final Rect shadowArea;
  final double lift;

  const HoverImage({
    super.key,
    required this.file,
    required this.shadow,
    required this.image,
    required this.shadowArea,
    this.lift = 8,
  });

  @override
  State<HoverImage> createState() => _HoverImageState();
}

class _HoverImageState extends State<HoverImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3600),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) {
            final up = 0.5 - 0.5 * math.cos(2 * math.pi * _c.value);
            return Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fromRect(
                  rect: widget.shadowArea,
                  child: Opacity(
                    opacity: 1 - 0.35 * up,
                    child: Transform.scale(
                      scale: 1 - 0.12 * up,
                      child: Image.asset('lib/assets/images/${widget.shadow}',
                          fit: BoxFit.fill),
                    ),
                  ),
                ),
                Positioned.fromRect(
                  rect: widget.image.shift(Offset(0, -widget.lift * up)),
                  child: Image.asset('lib/assets/images/${widget.file}',
                      fit: BoxFit.fill, filterQuality: FilterQuality.high),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
