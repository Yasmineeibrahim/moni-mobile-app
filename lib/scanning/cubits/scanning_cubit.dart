import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/scanning/cubits/capture_mode.dart';
import 'package:moni_app/scanning/cubits/scanning_state.dart';

class ScanningCubit extends Cubit<ScanningState> {
  ScanningCubit() : super(const ScanningState());

  void selectMode(CaptureMode mode) =>
      emit(state.copyWith(mode: mode, scanning: false));

  void setCaptureIn3D(bool value) => emit(state.copyWith(captureIn3D: value));

  void setComeBackAfter(bool value) =>
      emit(state.copyWith(comeBackAfter: value));

  void startScan() {
    debugPrint('Scan started: ${state.mode?.name}, 3D ${state.captureIn3D}, '
        'come back ${state.comeBackAfter}');
    emit(state.copyWith(scanning: true));
  }

  void togglePause() {
    debugPrint(state.paused ? 'Scan resumed' : 'Scan paused');
    emit(state.copyWith(paused: !state.paused));
  }

  void wrapUp() {
    debugPrint('Scan wrapped up at ${(state.progress * 100).round()}%');
    emit(state.copyWith(scanning: false, paused: false));
  }
}
