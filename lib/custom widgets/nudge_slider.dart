import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/custom widgets/progress_bar.dart';

class NudgeSlider extends StatelessWidget {
  final double fraction;
  final ValueChanged<double> onChanged;
  const NudgeSlider(
      {super.key, required this.fraction, required this.onChanged});

  static const double _w = 104;
  static const double _knob = 24;

  void _set(double dx) {
    final f = ((dx - _knob / 2) / (_w - _knob)).clamp(0.0, 1.0).toDouble();
    onChanged(f);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onPanStart: (d) => _set(d.localPosition.dx),
      onPanUpdate: (d) => _set(d.localPosition.dx),
      onTapDown: (d) => _set(d.localPosition.dx),
      child: SizedBox(
        width: _w,
        height: 28,
        child: Center(
          child: ProgressBar(
            value: fraction,
            width: _w,
            thickness: 4,
            track: AppColors.lightGrey,
            fill: const LinearGradient(
                colors: [AppColors.redBright, AppColors.redBright]),
            knob: _knob,
          ),
        ),
      ),
    );
  }
}
