import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/contol/cubits/control_cubit.dart';
import 'package:moni_app/contol/cubits/control_state.dart';
import 'package:moni_app/core/models/pill_style.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/circle_button.dart';
import 'package:moni_app/custom widgets/pill_button.dart';
import 'package:moni_app/custom widgets/value_field.dart';

class ValueSheet extends StatefulWidget {
  final int focus;

  const ValueSheet({super.key, this.focus = 0});

  static Future<void> open(BuildContext context, {int focus = 0}) =>
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        barrierColor: const Color(0x33000000),
        builder: (_) => ValueSheet(focus: focus),
      );

  @override
  State<ValueSheet> createState() => _ValueSheetState();
}

class _ValueSheetState extends State<ValueSheet> {
  late final ControlState _s = context.read<ControlCubit>().state;
  late final _distance =
      TextEditingController(text: _s.distance.toStringAsFixed(2));
  late final _angle = TextEditingController(text: '${_s.angle.round()}');
  late final _speed = TextEditingController(text: _s.speed.toString());
  final _errors = <int, String>{};

  @override
  void dispose() {
    _distance.dispose();
    _angle.dispose();
    _speed.dispose();
    super.dispose();
  }

  double? _read(int i, TextEditingController c, double min, double max) {
    final v = double.tryParse(c.text);
    if (v == null) {
      _errors[i] = 'Enter a number';
    } else if (v < min || v > max) {
      _errors[i] = 'Use ${_fmt(min)} to ${_fmt(max)}';
    } else {
      return v;
    }
    return null;
  }

  String _fmt(double v) =>
      v == v.roundToDouble() ? '${v.round()}' : v.toString();

  void _apply() {
    _errors.clear();
    final d =
        _read(0, _distance, ControlState.minDistance, ControlState.maxDistance);
    final a = _read(1, _angle, -180, 180);
    final s = _read(2, _speed, ControlState.minSpeed, ControlState.maxSpeed);
    if (_errors.isNotEmpty) {
      setState(() {});
      return;
    }
    context.read<ControlCubit>().setValues(distance: d, angle: a, speed: s);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.viewInsetsOf(context).bottom;
    final safe = MediaQuery.paddingOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: inset),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          boxShadow: [
            BoxShadow(
                color: Color(0x1F000000),
                blurRadius: 30,
                offset: Offset(0, -6)),
          ],
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(24, 10, 24, 20 + safe),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: AppColors.lightGrey,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Text('Enter values',
                      style: interStyle(22, FontWeight.w700, AppColors.ink,
                          ls: -0.02)),
                  const Spacer(),
                  CircleButton(
                    icon: Icons.close,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              ValueField(
                label: 'Distance',
                range: '0.1 – 3 m',
                unit: 'm',
                controller: _distance,
                autofocus: widget.focus == 0,
                error: _errors[0],
              ),
              const SizedBox(height: 14),
              ValueField(
                label: 'Angle',
                range: '-180 – 180°',
                unit: '°',
                controller: _angle,
                signed: true,
                autofocus: widget.focus == 1,
                error: _errors[1],
              ),
              const SizedBox(height: 14),
              ValueField(
                label: 'Speed',
                range: '0.1 – 0.5 m/s',
                unit: 'm/s',
                controller: _speed,
                autofocus: widget.focus == 2,
                error: _errors[2],
                action: TextInputAction.done,
                onDone: _apply,
              ),
              const SizedBox(height: 22),
              LayoutBuilder(
                builder: (context, box) => PillButton(
                  label: 'Apply',
                  style: PillStyle.red,
                  icon: Icons.check_rounded,
                  width: box.maxWidth,
                  onTap: _apply,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
