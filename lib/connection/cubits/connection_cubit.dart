import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------
enum RobotConnectionStatus { idle, connecting, connected, notResponding }

@immutable
class RobotConnectionState {
  /// The 5-digit ID typed on the Connect Your Robot screen.
  final String robotId;
  final RobotConnectionStatus status;

  /// Index of the selected network on the Wi-Fi Setup screen.
  final int selectedNetwork;
  final bool hidePassword;

  /// The network MONI joined, null until "Join" is pressed.
  final String? joinedNetwork;

  const RobotConnectionState({
    this.robotId = '',
    this.status = RobotConnectionStatus.idle,
    this.selectedNetwork = 0,
    this.hidePassword = true,
    this.joinedNetwork,
  });

  bool get isIdComplete => robotId.length == ConnectionCubit.idLength;

  RobotConnectionState copyWith({
    String? robotId,
    RobotConnectionStatus? status,
    int? selectedNetwork,
    bool? hidePassword,
    String? joinedNetwork,
  }) {
    return RobotConnectionState(
      robotId: robotId ?? this.robotId,
      status: status ?? this.status,
      selectedNetwork: selectedNetwork ?? this.selectedNetwork,
      hidePassword: hidePassword ?? this.hidePassword,
      joinedNetwork: joinedNetwork ?? this.joinedNetwork,
    );
  }
}

// ---------------------------------------------------------------------------
// Cubit
// ---------------------------------------------------------------------------
class ConnectionCubit extends Cubit<RobotConnectionState> {
  ConnectionCubit() : super(const RobotConnectionState());

  static const int idLength = 5;

  /// How long the "Connecting to MONI…" screen runs.
  static const connectDuration = Duration(seconds: 4);

  /// Demo rule: this ID pretends the robot does not answer, so you can see
  /// the "Not Responding" screen. Any other ID connects.
  static const demoOfflineId = '00000';

  /// Networks shown on the Wi-Fi Setup screen.
  static const networks = ['01', '02', '03'];

  void setRobotId(String id) {
    if (id != state.robotId) emit(state.copyWith(robotId: id));
  }

  Future<void> connect() async {
    if (!state.isIdComplete) return;
    emit(state.copyWith(status: RobotConnectionStatus.connecting));
    // TODO: replace with the real robot connection.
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

  /// Any password is accepted for now.
  void joinWifi(String password) {
    // TODO: send the network name and password to the robot.
    emit(state.copyWith(joinedNetwork: networks[state.selectedNetwork]));
  }
}
