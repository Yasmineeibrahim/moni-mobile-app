import 'package:flutter/material.dart';

class ShieldImage {
  const ShieldImage(this.file, this.x, this.y, this.w, this.h);

  final String file;
  final double x, y, w, h;

  Offset get center => Offset(x + w / 2, y + h / 2);
}
