import 'package:flutter/material.dart';

class ScaledBox extends StatelessWidget {
  final Rect rect;
  final double k;
  final Widget child;

  const ScaledBox(
      {super.key, required this.rect, required this.k, required this.child});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: rect.left * k,
      top: rect.top * k,
      width: rect.width * k,
      height: rect.height * k,
      child: child,
    );
  }
}
