import 'package:flutter/foundation.dart';

import 'package:moni_app/contol/cubits/drive_command.dart';

@immutable
class ControlState {
  final double distance;
  final double angle;
  final double speed;
  final DriveCommand? lastCommand;
  final DriveCommand? held;

  const ControlState({
    this.distance = 0.5,
    this.angle = 30,
    this.speed = 0.2,
    this.lastCommand,
    this.held,
  });

  static const minDistance = 0.1;
  static const maxDistance = 3.0;
  static const minSpeed = 0.1;
  static const maxSpeed = 0.5;

  double get distanceFraction =>
      ((distance - minDistance) / (maxDistance - minDistance))
          .clamp(0.0, 1.0)
          .toDouble();
  double get angleFraction => ((angle + 180) / 360).clamp(0.0, 1.0).toDouble();
  double get speedFraction =>
      ((speed - minSpeed) / (maxSpeed - minSpeed)).clamp(0.0, 1.0).toDouble();

  String get distanceText => '${distance.toStringAsFixed(2)} m';
  String get angleText => '${angle.round()}°';
  String get speedText {
    final s = speed.toStringAsFixed(2);
    return '${s.endsWith('0') ? s.substring(0, s.length - 1) : s} m/s';
  }

  ControlState copyWith({
    double? distance,
    double? angle,
    double? speed,
    DriveCommand? lastCommand,
    DriveCommand? held,
    bool release = false,
  }) {
    return ControlState(
      distance: distance ?? this.distance,
      angle: angle ?? this.angle,
      speed: speed ?? this.speed,
      lastCommand: lastCommand ?? this.lastCommand,
      held: release ? null : held ?? this.held,
    );
  }
}
