import 'package:flutter/foundation.dart';

@immutable
class HomeState {
  final bool sleep;

  const HomeState({this.sleep = false});

  HomeState copyWith({bool? sleep}) => HomeState(sleep: sleep ?? this.sleep);
}
