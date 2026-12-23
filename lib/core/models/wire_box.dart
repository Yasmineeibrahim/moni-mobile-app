import 'package:flutter/material.dart';

import 'package:moni_app/painters/survey_wireframe_painter.dart';

class WireBox {
  const WireBox(this.x0, this.x1, this.y0, this.y1, this.z0, this.z1);

  final double x0, x1, y0, y1, z0, z1;

  Offset _v(double x, double y, double z) =>
      SurveyWireframePainter.project(x, y, z);

  void draw(Path front, Path back, List<(Path, double)> fills, double p,
      {required double faceAlpha, Path? grid}) {
    if (p <= 0) return;
    final s = SurveyWireframePainter.segment;
    final e = SurveyWireframePainter.ease;
    final trace = SurveyWireframePainter.trace;

    final base = e(s(p, 0, 0.3));
    trace(front, [_v(x0, y0, z0), _v(x1, y0, z0), _v(x1, y1, z0)], base);
    trace(back, [_v(x0, y0, z0), _v(x0, y1, z0), _v(x1, y1, z0)], base);

    final rise = e(s(p, 0.25, 0.6));
    if (rise > 0) {
      final z = z0 + (z1 - z0) * rise;
      for (final (x, y) in [(x0, y0), (x1, y0), (x1, y1)]) {
        trace(front, [_v(x, y, z0), _v(x, y, z)], 1);
      }
      trace(back, [_v(x0, y1, z0), _v(x0, y1, z)], 1);
    }

    final top = e(s(p, 0.55, 0.9));
    trace(front, [_v(x0, y0, z1), _v(x1, y0, z1), _v(x1, y1, z1)], top);
    trace(front, [_v(x0, y0, z1), _v(x0, y1, z1), _v(x1, y1, z1)], top);

    final fill = e(s(p, 0.6, 1));
    if (fill > 0) {
      Path quad(List<Offset> q) => Path()..addPolygon(q, true);
      fills.add((
        quad([_v(x0, y0, z1), _v(x1, y0, z1), _v(x1, y1, z1), _v(x0, y1, z1)]),
        faceAlpha * fill * 1.3,
      ));
      fills.add((
        quad([_v(x0, y0, z0), _v(x1, y0, z0), _v(x1, y0, z1), _v(x0, y0, z1)]),
        faceAlpha * fill,
      ));
      fills.add((
        quad([_v(x1, y0, z0), _v(x1, y1, z0), _v(x1, y1, z1), _v(x1, y0, z1)]),
        faceAlpha * fill * 0.7,
      ));
      if (grid != null) {
        const n = 3;
        for (var i = 1; i < n; i++) {
          final f = i / n;
          final x = x0 + (x1 - x0) * f;
          final y = y0 + (y1 - y0) * f;
          final z = z0 + (z1 - z0) * f;
          trace(grid, [_v(x, y0, z1), _v(x, y1, z1)], fill);
          trace(grid, [_v(x0, y, z1), _v(x1, y, z1)], fill);
          trace(grid, [_v(x0, y0, z), _v(x1, y0, z), _v(x1, y1, z)], fill);
          trace(grid, [_v(x, y0, z0), _v(x, y0, z1)], fill);
          trace(grid, [_v(x1, y, z0), _v(x1, y, z1)], fill);
        }
      }
    }
  }
}
