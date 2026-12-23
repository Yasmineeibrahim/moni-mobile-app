import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/viewing/cubits/viewing_state.dart';

class ViewingCubit extends Cubit<ViewingState> {
  ViewingCubit() : super(const ViewingState());

  static const rooms = [
    ('Kitchen', Icons.soup_kitchen_outlined),
    ('Office', Icons.desktop_windows_outlined),
    ('Bedroom', Icons.bed_outlined),
    ('Garage', Icons.directions_car_outlined),
    ('Living Room', Icons.weekend_outlined),
  ];

  void toggleLive() => emit(state.copyWith(live: !state.live));

  void toggleWalls() => emit(state.copyWith(walls: !state.walls));

  void toggleCleanMap() => emit(state.copyWith(cleanMap: !state.cleanMap));

  void pickRoom(int i) => emit(state.copyWith(room: state.room == i ? -1 : i));

  void openSheet() => emit(state.copyWith(sheet: true));

  void closeSheet() => emit(state.copyWith(sheet: false));

  void calibrate() => debugPrint('Calibrate laser pressed');

  void sendHere() => debugPrint('Send Here pressed');

  void saveSpot() => debugPrint('Save Spot pressed');

  void option(String name) => debugPrint('$name pressed');
}
