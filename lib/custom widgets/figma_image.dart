import 'package:flutter/material.dart';

class FigmaImage extends StatelessWidget {
  final String file;
  final double left;
  final double top;
  final double width;
  final double? height;

  const FigmaImage(this.file, this.left, this.top, this.width, this.height,
      {super.key});

  const FigmaImage.fitWidth(this.file, this.left, this.top, this.width,
      {super.key})
      : height = null;

  @override
  Widget build(BuildContext context) {
    final fixedHeight = height != null;
    return Positioned(
      left: left,
      top: top,
      width: width,
      height: height,
      child: Image.asset(
        'lib/assets/images/$file',
        width: fixedHeight ? null : width,
        fit: fixedHeight ? BoxFit.fill : BoxFit.fitWidth,
        filterQuality: FilterQuality.high,
        errorBuilder: (context, error, stack) {
          debugPrint('PROBLEM WITH IMAGE: lib/assets/images/$file');
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
