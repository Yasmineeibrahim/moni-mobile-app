import 'package:flutter/material.dart';

import 'package:moni_app/custom widgets/screen_section.dart';

class OnboardingSlide extends StatelessWidget {
  final Gradient gradient;
  final Rect art;
  final List<Widget> layers;
  final List<Widget> heading;
  final Rect titleArea;
  final Rect titleLandscape;

  const OnboardingSlide({
    super.key,
    required this.gradient,
    required this.art,
    required this.layers,
    required this.heading,
    this.titleArea = const Rect.fromLTWH(0, 110, 393, 225),
    this.titleLandscape = const Rect.fromLTWH(430, 70, 393, 225),
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(gradient: gradient),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ScreenSection(
            portrait: art,
            landscape: const Rect.fromLTWH(0, 0, 426, 393),
            clip: true,
            feather: 0.06,
            children: layers,
          ),
          ScreenSection(
            portrait: titleArea,
            landscape: titleLandscape,
            children: heading,
          ),
        ],
      ),
    );
  }
}
