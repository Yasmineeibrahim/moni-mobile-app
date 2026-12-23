import 'package:flutter/foundation.dart';

import 'package:moni_app/scanning/cubits/capture_mode.dart';

@immutable
class ScanningState {
  final CaptureMode? mode;
  final bool captureIn3D;
  final bool comeBackAfter;
  final bool scanning;
  final bool paused;
  final double progress;
  final int walls;
  final int photos;

  const ScanningState({
    this.mode,
    this.captureIn3D = true,
    this.comeBackAfter = true,
    this.scanning = false,
    this.paused = false,
    this.progress = 0.74,
    this.walls = 32,
    this.photos = 94,
  });

  ScanningState copyWith({
    CaptureMode? mode,
    bool? captureIn3D,
    bool? comeBackAfter,
    bool? scanning,
    bool? paused,
    double? progress,
    int? walls,
    int? photos,
  }) {
    return ScanningState(
      mode: mode ?? this.mode,
      captureIn3D: captureIn3D ?? this.captureIn3D,
      comeBackAfter: comeBackAfter ?? this.comeBackAfter,
      scanning: scanning ?? this.scanning,
      paused: paused ?? this.paused,
      progress: progress ?? this.progress,
      walls: walls ?? this.walls,
      photos: photos ?? this.photos,
    );
  }
}
