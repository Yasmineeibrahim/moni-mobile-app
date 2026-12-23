import 'dart:ui';

class CrackImage {
  const CrackImage(this.file, this.x, this.y, this.w, this.h);

  final String file;
  final double x, y, w, h;

  Rect get rect => Rect.fromLTWH(x, y, w, h);
}
