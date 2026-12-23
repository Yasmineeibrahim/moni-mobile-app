import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/connection/cubits/connection_cubit.dart';
import 'package:moni_app/contol/cubits/control_cubit.dart';
import 'package:moni_app/home/cubits/home_cubit.dart';
import 'package:moni_app/onboarding/screens/onboarding_7_screen.dart';
import 'package:moni_app/scanning/cubits/scanning_cubit.dart';
import 'package:moni_app/settings/cubits/projects_cubit.dart';
import 'package:moni_app/viewing/cubits/viewing_cubit.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ConnectionCubit()),
        BlocProvider(create: (_) => HomeCubit()),
        BlocProvider(create: (_) => ControlCubit()),
        BlocProvider(create: (_) => ScanningCubit()),
        BlocProvider(create: (_) => ViewingCubit()),
        BlocProvider(create: (_) => ProjectsCubit()),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: OnboardingScreen(),
      ),
    );
  }
}
