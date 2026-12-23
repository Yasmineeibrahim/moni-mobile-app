import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/contol/cubits/control_state.dart';
import 'package:moni_app/contol/cubits/drive_command.dart';

class ControlCubit extends Cubit<ControlState> {
  ControlCubit() : super(const ControlState());

  void hold(DriveCommand command) {
    if (state.held == command) return;
    debugPrint('Drive ${command.name}');
    emit(state.copyWith(held: command, lastCommand: command));
  }

  void release() {
    if (state.held == null) return;
    if (state.held != DriveCommand.stop) debugPrint('Drive stop');
    emit(state.copyWith(release: true, lastCommand: DriveCommand.stop));
  }

  double _distance(double v) => ((v * 100).round() / 100)
      .clamp(ControlState.minDistance, ControlState.maxDistance)
      .toDouble();

  double _angle(double v) => v.roundToDouble().clamp(-180.0, 180.0).toDouble();

  double _speed(double v) => ((v * 100).round() / 100)
      .clamp(ControlState.minSpeed, ControlState.maxSpeed)
      .toDouble();

  void setDistanceFraction(double f) {
    final v = ControlState.minDistance +
        f * (ControlState.maxDistance - ControlState.minDistance);
    emit(state.copyWith(distance: _distance((v * 20).round() / 20)));
  }

  void setAngle(double degrees) => emit(state.copyWith(angle: _angle(degrees)));

  void setAngleFraction(double f) => setAngle(f * 360 - 180);

  void setSpeedFraction(double f) {
    final v = ControlState.minSpeed +
        f * (ControlState.maxSpeed - ControlState.minSpeed);
    emit(state.copyWith(speed: _speed((v * 10).round() / 10)));
  }

  void setValues({double? distance, double? angle, double? speed}) {
    emit(state.copyWith(
      distance: distance == null ? null : _distance(distance),
      angle: angle == null ? null : _angle(angle),
      speed: speed == null ? null : _speed(speed),
    ));
  }

  void move() {
    debugPrint('Move: ${state.distanceText}, ${state.angleText}, '
        '${state.speedText}');
  }
}
