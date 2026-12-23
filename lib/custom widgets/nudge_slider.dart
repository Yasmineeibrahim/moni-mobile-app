import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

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
    final x = fraction * (_w - _knob);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onPanStart: (d) => _set(d.localPosition.dx),
      onPanUpdate: (d) => _set(d.localPosition.dx),
      onTapDown: (d) => _set(d.localPosition.dx),
      child: SizedBox(
        width: _w,
        height: 28,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: 12,
              height: 4,
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.lightGrey,
                    borderRadius: BorderRadius.circular(2)),
              ),
            ),
            Positioned(
              left: 0,
              top: 12,
              width: x + _knob / 2,
              height: 4,
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.redBright,
                    borderRadius: BorderRadius.circular(2)),
              ),
            ),
            Positioned(
              left: x,
              top: 2,
              child: Container(
                width: _knob,
                height: _knob,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.redBright, width: 2),
                  boxShadow: const [
                    BoxShadow(
                        color: Color(0x33000000),
                        blurRadius: 6,
                        offset: Offset(0, 2)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
