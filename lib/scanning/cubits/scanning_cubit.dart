import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------
enum CaptureMode { drawZone, coverEverything, goStraight }

@immutable
class ScanningState {
  final CaptureMode? mode;

  /// Draw Zone: "Capture in 3D".
  final bool captureIn3D;

  /// Draw Zone: "Come Back After".
  final bool comeBackAfter;

  /// true once "Hold to Scan" has been held long enough.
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

// ---------------------------------------------------------------------------
// Cubit
// ---------------------------------------------------------------------------
class ScanningCubit extends Cubit<ScanningState> {
  ScanningCubit() : super(const ScanningState());

  /// Picking a capture option starts a fresh scan setup.
  void selectMode(CaptureMode mode) =>
      emit(state.copyWith(mode: mode, scanning: false));

  void setCaptureIn3D(bool value) => emit(state.copyWith(captureIn3D: value));

  void setComeBackAfter(bool value) =>
      emit(state.copyWith(comeBackAfter: value));

  void startScan() {
    // TODO: tell the robot to start scanning.
    debugPrint('Scan started: ${state.mode?.name}, 3D ${state.captureIn3D}, '
        'come back ${state.comeBackAfter}');
    emit(state.copyWith(scanning: true));
  }
}
