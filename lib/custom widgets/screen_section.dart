import 'package:flutter/material.dart';

import 'package:moni_app/custom widgets/edge_fade.dart';
import 'package:moni_app/custom widgets/landscape_scope.dart';

class ScreenSection extends StatelessWidget {
  const ScreenSection({
    super.key,
    required this.portrait,
    required this.landscape,
    required this.children,
    this.alignment = Alignment.center,
    this.clip = false,
    this.feather = 0,
  });

  final Rect portrait;
  final Rect landscape;
  final List<Widget> children;
  final Alignment alignment;

  final bool clip;

  final double feather;

  @override
  Widget build(BuildContext context) {
    final layout = LandscapeScope.maybeOf(context);
    final layer = Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.none,
      children: children,
    );
    if (layout == null || !layout.landscape) {
      return Positioned.fill(child: layer);
    }

    final full = layout.portraitSize;
    Widget window = SizedBox.fromSize(
      size: portrait.size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: -portrait.left,
            top: -portrait.top,
            width: full.width,
            height: full.height,
            child: layer,
          ),
        ],
      ),
    );
    if (clip || feather > 0) window = ClipRect(child: window);
    if (feather > 0) {
      window = EdgeFade(
        axis: Axis.vertical,
        feather: feather,
        child: EdgeFade(axis: Axis.horizontal, feather: feather, child: window),
      );
    }
    return Positioned.fromRect(
      rect: landscape,
      child: FittedBox(alignment: alignment, child: window),
    );
  }
}
