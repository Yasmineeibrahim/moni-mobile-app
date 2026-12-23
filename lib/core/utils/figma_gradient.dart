import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:moni_app/core/constants/design_size.dart';

LinearGradient figmaGradient(
    double deg, List<Color> colors, List<double> stops) {
  final a = deg * math.pi / 180;
  final dx = math.sin(a);
  final dy = -math.cos(a);
  final len = (kWidth * dx).abs() + (kHeight * dy).abs();
  return LinearGradient(
    begin: Alignment(-dx * len / kWidth, -dy * len / kHeight),
    end: Alignment(dx * len / kWidth, dy * len / kHeight),
    colors: colors,
    stops: stops,
  );
}
