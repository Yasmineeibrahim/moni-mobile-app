import 'package:flutter/material.dart';

import 'package:moni_app/painters/room_model_painter.dart';

class RotatingRoom extends StatefulWidget {
  const RotatingRoom({super.key});

  @override
  State<RotatingRoom> createState() => _RotatingRoomState();
}

class _RotatingRoomState extends State<RotatingRoom>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 120),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(painter: RoomModelPainter(_c)),
    );
  }
}
