import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/contol/cubits/control_state.dart';
import 'package:moni_app/contol/cubits/drive_command.dart';

class ControlCubit extends Cubit<ControlState> {
  ControlCubit() : super(const ControlState());

  void drive(DriveCommand command) {
    debugPrint('Drive ${command.name}');
    emit(state.copyWith(lastCommand: command));
  }

  void setDistanceFraction(double f) {
    final v = 0.1 + f * 0.9;
    emit(state.copyWith(
        distance: ((v * 20).round() / 20).clamp(0.1, 1.0).toDouble()));
  }

  void setAngle(double degrees) => emit(state.copyWith(
      angle: degrees.roundToDouble().clamp(-180.0, 180.0).toDouble()));

  void setAngleFraction(double f) => setAngle(f * 360 - 180);

  void setSpeedFraction(double f) {
    final v = 0.1 + f * 0.4;
    emit(state.copyWith(
        speed: ((v * 10).round() / 10).clamp(0.1, 0.5).toDouble()));
  }

  void move() {
    debugPrint('Move: ${state.distance.toStringAsFixed(2)} m, '
        '${state.angle.round()} deg, ${state.speed.toStringAsFixed(1)} m/s');
  }
}
