import 'dart:ui';

class TileImage {
  const TileImage(
    this.file,
    this.x,
    this.y,
    this.w,
    this.h, {
    this.lift = 0,
    this.drift = 0,
    this.tilt = 0,
    this.phase = 0,
  });

  final String file;
  final double x, y, w, h;

  Rect get rect => Rect.fromLTWH(x, y, w, h);

  final double lift;

  final double drift;

  final double tilt;

  final double phase;
}
