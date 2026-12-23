import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:moni_app/connection/cubits/connection_cubit.dart';
import 'package:moni_app/connection/screens/not_responding_screen.dart';
import 'package:moni_app/contol/cubits/control_cubit.dart';
import 'package:moni_app/home/cubits/home_cubit.dart';
import 'package:moni_app/onboarding/screens/onboarding_7_screen.dart';
import 'package:moni_app/scanning/cubits/scanning_cubit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
  ));
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // The cubits sit above MaterialApp so every screen can reach them,
    // even after pushAndRemoveUntil clears the navigation stack.
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ConnectionCubit()),
        BlocProvider(create: (_) => HomeCubit()),
        BlocProvider(create: (_) => ControlCubit()),
        BlocProvider(create: (_) => ScanningCubit()),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        // home: OnboardingScreen(),
        home: NotRespondingScreen(),
      ),
    );
  }
}
