import 'package:flutter/foundation.dart';

import 'package:moni_app/connection/cubits/connection_cubit.dart';
import 'package:moni_app/connection/cubits/robot_connection_status.dart';

@immutable
class RobotConnectionState {
  final String robotId;
  final RobotConnectionStatus status;

  final int selectedNetwork;
  final bool hidePassword;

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
