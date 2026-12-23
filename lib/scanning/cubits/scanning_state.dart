import 'package:flutter/foundation.dart';

import 'package:moni_app/scanning/cubits/capture_mode.dart';

@immutable
class ScanningState {
  final CaptureMode? mode;

  final bool captureIn3D;

  final bool comeBackAfter;

  final bool scanning;

  const ScanningState({
    this.mode,
    this.captureIn3D = true,
    this.comeBackAfter = true,
    this.scanning = false,
  });

  ScanningState copyWith({
    CaptureMode? mode,
    bool? captureIn3D,
    bool? comeBackAfter,
    bool? scanning,
  }) {
    return ScanningState(
      mode: mode ?? this.mode,
      captureIn3D: captureIn3D ?? this.captureIn3D,
      comeBackAfter: comeBackAfter ?? this.comeBackAfter,
      scanning: scanning ?? this.scanning,
    );
  }
}
