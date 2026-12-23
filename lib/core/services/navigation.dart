import 'package:flutter/material.dart';

import 'package:moni_app/contol/screens/drive_screen.dart';
import 'package:moni_app/home/screens/home_screen.dart';
import 'package:moni_app/home/screens/on_hold_screen.dart';
import 'package:moni_app/scanning/screens/capture_screen.dart';

Route<T> fadeRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    pageBuilder: (_, _, _) => page,
    transitionsBuilder: (_, animation, _, child) =>
        FadeTransition(opacity: animation, child: child),
    transitionDuration: const Duration(milliseconds: 300),
  );
}

void replaceAll(BuildContext context, Widget page) =>
    Navigator.of(context).pushAndRemoveUntil(fadeRoute(page), (route) => false);

void openOnHold(BuildContext context) =>
    Navigator.of(context).push(fadeRoute(const OnHoldScreen()));

void goHome(BuildContext context) => replaceAll(context, const HomeScreen());

void goTab(BuildContext context, int i) {
  switch (i) {
    case 0:
      goHome(context);
    case 1:
      replaceAll(context, const DriveScreen());
    case 2:
      replaceAll(context, const CaptureScreen());
    default:
      debugPrint('Tab $i pressed (screen not built yet)');
  }
}
