import 'package:flutter/material.dart';

import 'package:moni_app/core/animation/model_sway.dart';
import 'package:moni_app/custom widgets/anim_image.dart';

class PlanImage extends StatelessWidget {
  final String file;
  final double left;
  final double top;
  final double width;
  final double height;
  final bool visible;
  final bool sway;

  const PlanImage(
    this.file, {
    super.key,
    required this.left,
    required this.top,
    required this.width,
    required this.height,
    this.visible = true,
    this.sway = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
      left: left,
      top: top,
      width: width,
      height: height,
      child: IgnorePointer(
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: const Duration(milliseconds: 300),
          child: sway
              ? ModelSway(child: AnimImage('lib/assets/images/$file'))
              : AnimImage('lib/assets/images/$file'),
        ),
      ),
    );
  }
}
