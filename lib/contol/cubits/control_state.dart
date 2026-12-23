import 'package:flutter/foundation.dart';

import 'package:moni_app/contol/cubits/drive_command.dart';

@immutable
class ControlState {
  final double distance;

  final double angle;

  final double speed;

  final DriveCommand? lastCommand;

  const ControlState({
    this.distance = 0.5,
    this.angle = 30,
    this.speed = 0.2,
    this.lastCommand,
  });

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
