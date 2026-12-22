import 'package:flutter/material.dart';

/// Tells the widgets inside a [PhoneCanvas] whether it is showing its
/// landscape layout, and the size of the portrait design.
class CanvasLayout extends InheritedWidget {
  const CanvasLayout({
    super.key,
    required this.landscape,
    required this.portraitSize,
    required super.child,
  });

  final bool landscape;
  final Size portraitSize;

  static CanvasLayout? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<CanvasLayout>();

  static bool isLandscape(BuildContext context) =>
      maybeOf(context)?.landscape ?? false;

  @override
  bool updateShouldNotify(CanvasLayout old) =>
      old.landscape != landscape || old.portraitSize != portraitSize;
}

/// A group of widgets placed in portrait design coordinates.
///
/// In portrait the group sits exactly where its widgets say. In landscape
/// the [portrait] window of the design is cut out and fitted into the
/// [landscape] rectangle of the landscape design, so every screen can move
/// its picture, title and controls side by side without building anything
/// twice.
class CanvasZone extends StatelessWidget {
  const CanvasZone({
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

  /// Cut away anything drawn outside the [portrait] window (needed for
  /// full-screen backgrounds and painters).
  final bool clip;

  /// Fades the window's edges out over this fraction of its size, so a
  /// clipped background has no hard edge.
  final double feather;

  @override
  Widget build(BuildContext context) {
    final layout = CanvasLayout.maybeOf(context);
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
      window = _fade(_fade(window, Axis.horizontal), Axis.vertical);
    }
    return Positioned.fromRect(
      rect: landscape,
      child: FittedBox(alignment: alignment, child: window),
    );
  }

  Widget _fade(Widget child, Axis axis) {
    final f = feather.clamp(0.0, 0.5);
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) => LinearGradient(
        begin: axis == Axis.horizontal
            ? Alignment.centerLeft
            : Alignment.topCenter,
        end: axis == Axis.horizontal
            ? Alignment.centerRight
            : Alignment.bottomCenter,
        colors: const [
          Colors.transparent,
          Colors.white,
          Colors.white,
          Colors.transparent,
        ],
        stops: [0, f, 1 - f, 1],
      ).createShader(bounds),
      child: child,
    );
  }
}
