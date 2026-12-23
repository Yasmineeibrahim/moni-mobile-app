import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/constants/design_size.dart';
import 'package:moni_app/custom widgets/landscape_scope.dart';

class ScreenFrame extends StatelessWidget {
  final Widget child;
  final Gradient? gradient;
  final Color background;

  final bool lightStatusBar;

  final Size designSize;
  final Widget? backdrop;

  final Widget? landscapeBackdrop;

  final ({double portrait, double landscape})? keepAboveKeyboard;

  const ScreenFrame({
    super.key,
    required this.child,
    this.gradient,
    this.background = AppColors.canvas,
    this.lightStatusBar = false,
    this.designSize = const Size(kWidth, kHeight),
    this.backdrop,
    this.landscapeBackdrop,
    this.keepAboveKeyboard,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            lightStatusBar ? Brightness.light : Brightness.dark,
        statusBarBrightness:
            lightStatusBar ? Brightness.dark : Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: background,
        resizeToAvoidBottomInset: false,
        body: DecoratedBox(
          decoration: BoxDecoration(gradient: gradient),
          child: LayoutBuilder(
            builder: (context, screen) {
              final landscape = screen.maxWidth > screen.maxHeight;
              final design = landscape ? designSize.flipped : designSize;
              final canvas = LayoutBuilder(
                builder: (context, box) {
                  final sx = box.maxWidth / design.width;
                  final sy = box.maxHeight / design.height;
                  final contain = math.min(sx, sy);
                  final cover = math.max(sx, sy);
                  final scale = cover / contain <= 1.12 ? cover : contain;
                  final lift = _keyboardLift(context, box, design, scale,
                      landscape: landscape);
                  return ClipRect(
                    child: OverflowBox(
                      minWidth: design.width,
                      maxWidth: design.width,
                      minHeight: design.height,
                      maxHeight: design.height,
                      child: Transform.translate(
                        offset: Offset(0, -lift),
                        child: Transform.scale(
                          scale: scale,
                          child: SizedBox(
                            width: design.width,
                            height: design.height,
                            child: LandscapeScope(
                              landscape: landscape,
                              portraitSize: designSize,
                              child: child,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
              return Stack(
                fit: StackFit.expand,
                children: [
                  ?(landscape ? landscapeBackdrop ?? backdrop : backdrop),
                  landscape
                      ? SafeArea(bottom: false, child: canvas)
                      : canvas,
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  double _keyboardLift(
      BuildContext context, BoxConstraints box, Size design, double scale,
      {required bool landscape}) {
    final anchor = keepAboveKeyboard;
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    if (anchor == null || keyboard <= 0) return 0;
    final y = landscape ? anchor.landscape : anchor.portrait;
    final onScreen = box.maxHeight / 2 + (y - design.height / 2) * scale;
    return math.max(0, onScreen - (box.maxHeight - keyboard - 16));
  }
}
