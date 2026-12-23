import 'package:flutter/material.dart';

class LandscapeScope extends InheritedWidget {
  const LandscapeScope({
    super.key,
    required this.landscape,
    required this.portraitSize,
    required super.child,
  });

  final bool landscape;
  final Size portraitSize;

  static LandscapeScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<LandscapeScope>();

  static bool isLandscape(BuildContext context) =>
      maybeOf(context)?.landscape ?? false;

  @override
  bool updateShouldNotify(LandscapeScope old) =>
      old.landscape != landscape || old.portraitSize != portraitSize;
}
