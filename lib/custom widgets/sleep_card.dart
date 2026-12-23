import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/app_colors.dart';
import 'package:moni_app/core/utils/inter_style.dart';
import 'package:moni_app/custom widgets/red_switch.dart';
import 'package:moni_app/custom widgets/white_card.dart';
import 'package:moni_app/home/cubits/home_cubit.dart';
import 'package:moni_app/home/cubits/home_state.dart';

class SleepCard extends StatelessWidget {
  const SleepCard({super.key});

  @override
  Widget build(BuildContext context) {
    return WhiteCard(
      left: 29,
      top: 632,
      width: 338,
      height: 84,
      child: Stack(
        children: [
          const Positioned(
            left: 19,
            top: 24,
            child: Icon(Icons.dark_mode_outlined,
                size: 34, color: AppColors.redBright),
          ),
          Positioned(
            left: 73,
            top: 17,
            child: Text('Sleep',
                style:
                    interStyle(19, FontWeight.w700, AppColors.ink, ls: -0.015)),
          ),
          Positioned(
            left: 73,
            top: 43,
            child: Text('Power saving mode',
                style: interStyle(15, FontWeight.w400, AppColors.muted,
                    ls: -0.005)),
          ),
          Positioned(
            left: 263,
            top: 25,
            child: BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) => RedSwitch(
                value: state.sleep,
                onChanged: context.read<HomeCubit>().setSleep,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
