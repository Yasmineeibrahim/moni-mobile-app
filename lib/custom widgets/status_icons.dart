import 'package:flutter/material.dart';

import 'package:moni_app/app_colors.dart';

class StatusIcons extends StatelessWidget {
  final double left;
  final double top;
  final double gap;
  final double wifiSize;
  final double signalSize;
  final double batterySize;
  final bool wifiOff;
  final bool alertDot;
  final bool onlineDot;
  final bool greenBattery;
  final bool signalBars;

  const StatusIcons({
    super.key,
    this.left = 31,
    this.top = 72,
    this.gap = 18,
    this.wifiSize = 24,
    this.signalSize = 24,
    this.batterySize = 28,
    this.wifiOff = false,
    this.alertDot = false,
    this.onlineDot = false,
    this.greenBattery = false,
    this.signalBars = false,
  });

  @override
  Widget build(BuildContext context) {
    final dot = alertDot || onlineDot;
    return Positioned(
      left: left,
      top: top,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(wifiOff ? Icons.wifi_off : Icons.wifi,
              size: wifiSize,
              color: wifiOff ? AppColors.redBright : AppColors.iconGrey),
          SizedBox(width: gap),
          SizedBox(
            width: signalSize,
            height: signalSize,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(signalBars ? Icons.signal_cellular_alt : Icons.sensors,
                    size: signalSize, color: AppColors.iconGrey),
                if (dot)
                  Positioned(
                    left: 18.5,
                    top: 0,
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                          color: onlineDot
                              ? AppColors.online
                              : AppColors.redBright,
                          shape: BoxShape.circle),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(width: gap),
          Icon(Icons.battery_full,
              size: batterySize,
              color: greenBattery ? AppColors.online : AppColors.iconGrey),
        ],
      ),
    );
  }
}
