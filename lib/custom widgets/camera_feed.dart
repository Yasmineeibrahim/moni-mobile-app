import 'package:flutter/material.dart';

import 'package:moni_app/core/models/camera_mode.dart';

class CameraFeed extends StatelessWidget {
  final CameraMode view;
  final double width;
  final double height;

  const CameraFeed(
      {super.key,
      required this.view,
      required this.width,
      required this.height});

  static const _depthFilter = ColorFilter.matrix([
    0.9,
    0.9,
    0.9,
    0,
    -150,
    0.1,
    0.1,
    0.1,
    0,
    -20,
    0.12,
    0.12,
    0.12,
    0,
    -20,
    0,
    0,
    0,
    1,
    0,
  ]);

  @override
  Widget build(BuildContext context) {
    final feed = Image.asset(
      'lib/assets/images/Eyes/017_I_Camera_feed.png',
      width: width,
      height: height,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.high,
    );
    if (view == CameraMode.colour) return feed;
    return ColorFiltered(colorFilter: _depthFilter, child: feed);
  }
}
