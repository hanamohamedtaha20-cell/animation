import 'package:animation/home_screen.dart';
import 'package:animation/splash.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'manager/App_cubit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        "home screen": (context)=> const Splash(),
      },
      home:BlocProvider(
        create: (_) => SplashCubit(),child: HomeScreen()),
    );
  }
}

