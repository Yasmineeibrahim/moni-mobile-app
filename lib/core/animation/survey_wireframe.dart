import 'package:flutter/material.dart';

import 'package:moni_app/painters/survey_wireframe_painter.dart';

/// Looping isometric wireframe drawn over the New Survey card.
class SurveyWireframe extends StatefulWidget {
  const SurveyWireframe({super.key});

  @override
  State<SurveyWireframe> createState() => _SurveyWireframeState();
}

class _SurveyWireframeState extends State<SurveyWireframe>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 7500),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: IgnorePointer(
        child: CustomPaint(painter: SurveyWireframePainter(_c)),
      ),
    );
  }
}
