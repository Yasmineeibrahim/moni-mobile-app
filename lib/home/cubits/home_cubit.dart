import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/home/cubits/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState());

  void setSleep(bool value) => emit(state.copyWith(sleep: value));

  void toggleSleep() => setSleep(!state.sleep);
}
