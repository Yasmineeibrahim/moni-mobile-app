import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/models/camera_mode.dart';
import 'package:moni_app/custom widgets/camera_feed.dart';
import 'package:moni_app/custom widgets/refresh_button.dart';
import 'package:moni_app/painters/camera_painter.dart';

class CameraCard extends StatelessWidget {
  final CameraMode view;
  final Animation<double> pulse;
  final Animation<double> refreshSpin;
  final VoidCallback onRefresh;

  const CameraCard({
    super.key,
    required this.view,
    required this.pulse,
    required this.refreshSpin,
    required this.onRefresh,
  });

  static const _left = 29.0;
  static const _top = 286.0;
  static const _width = 338.0;
  static const _height = 438.0;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: _left,
      top: _top,
      width: _width,
      height: _height,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
                color: Color(0x1A000000),
                blurRadius: 24,
                offset: Offset(0, 10)),
          ],
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColors.white, width: 2),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Stack(
            fit: StackFit.expand,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: CameraFeed(
                    key: ValueKey(view),
                    view: view,
                    width: _width,
                    height: _height),
              ),
              AnimatedBuilder(
                animation: pulse,
                builder: (context, _) =>
                    CustomPaint(painter: CameraPainter(pulse.value)),
              ),
              Positioned(
                left: 106,
                top: 372,
                child: RefreshButton(spin: refreshSpin, onTap: onRefresh),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
