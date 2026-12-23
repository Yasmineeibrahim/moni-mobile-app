import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/connection/cubits/robot_connection_state.dart';
import 'package:moni_app/connection/cubits/robot_connection_status.dart';

class ConnectionCubit extends Cubit<RobotConnectionState> {
  ConnectionCubit() : super(const RobotConnectionState());

  static const int idLength = 5;

  static const connectDuration = Duration(seconds: 4);

  static const demoOfflineId = '00000';

  static const networks = ['01', '02', '03'];

  void setRobotId(String id) {
    if (id != state.robotId) emit(state.copyWith(robotId: id));
  }

  Future<void> connect() async {
    if (!state.isIdComplete) return;
    emit(state.copyWith(status: RobotConnectionStatus.connecting));
    await Future<void>.delayed(connectDuration);
    if (isClosed) return;
    emit(state.copyWith(
      status: state.robotId == demoOfflineId
          ? RobotConnectionStatus.notResponding
          : RobotConnectionStatus.connected,
    ));
  }

  void resetStatus() =>
      emit(state.copyWith(status: RobotConnectionStatus.idle));

  void selectNetwork(int i) => emit(state.copyWith(selectedNetwork: i));

  void togglePasswordVisibility() =>
      emit(state.copyWith(hidePassword: !state.hidePassword));

  void joinWifi(String password) {
    emit(state.copyWith(joinedNetwork: networks[state.selectedNetwork]));
  }
}
