import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------
enum DriveCommand {
  forwardLeft,
  forward,
  forwardRight,
  left,
  stop,
  right,
  backLeft,
  back,
  backRight,
  rotateLeft,
  rotateRight,
}

@immutable
class ControlState {
  /// Nudge distance in metres, 0.1 - 1.0.
  final double distance;

  /// Nudge angle in degrees, -180 - 180 (0 = straight ahead).
  final double angle;

  /// Nudge speed in m/s, 0.1 - 0.5.
  final double speed;

  /// The last drive-pad key pressed.
  final DriveCommand? lastCommand;

  const ControlState({
    this.distance = 0.5,
    this.angle = 30,
    this.speed = 0.2,
    this.lastCommand,
  });

  // 0..1 positions for the sliders and the dial.
  double get distanceFraction =>
      ((distance - 0.1) / 0.9).clamp(0.0, 1.0).toDouble();
  double get angleFraction => ((angle + 180) / 360).clamp(0.0, 1.0).toDouble();
  double get speedFraction => ((speed - 0.1) / 0.4).clamp(0.0, 1.0).toDouble();

  ControlState copyWith({
    double? distance,
    double? angle,
    double? speed,
    DriveCommand? lastCommand,
  }) {
    return ControlState(
      distance: distance ?? this.distance,
      angle: angle ?? this.angle,
      speed: speed ?? this.speed,
      lastCommand: lastCommand ?? this.lastCommand,
    );
  }
}

// ---------------------------------------------------------------------------
// Cubit
// ---------------------------------------------------------------------------
class ControlCubit extends Cubit<ControlState> {
  ControlCubit() : super(const ControlState());

  /// Drive screen: one press of a pad key.
  void drive(DriveCommand command) {
    // TODO: send the command to the robot.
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

  /// Nudge screen: "Move" button.
  void move() {
    // TODO: send the nudge to the robot.
    debugPrint('Move: ${state.distance.toStringAsFixed(2)} m, '
        '${state.angle.round()} deg, ${state.speed.toStringAsFixed(1)} m/s');
  }
}
