import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------
@immutable
class HomeState {
  /// Sleep (power saving) mode.
  final bool sleep;

  const HomeState({this.sleep = false});

  HomeState copyWith({bool? sleep}) => HomeState(sleep: sleep ?? this.sleep);
}

// ---------------------------------------------------------------------------
// Cubit
// ---------------------------------------------------------------------------
class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState());

  void setSleep(bool value) => emit(state.copyWith(sleep: value));

  void toggleSleep() => setSleep(!state.sleep);
}
