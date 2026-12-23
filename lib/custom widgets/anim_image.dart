import 'package:flutter/material.dart';

class AnimImage extends StatelessWidget {
  final String path;
  final double? width;
  final double? height;

  const AnimImage(this.path, {super.key, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      width: width,
      height: height,
      fit: BoxFit.fill,
      filterQuality: FilterQuality.high,
    );
  }
}
