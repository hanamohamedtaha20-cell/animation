import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'manager/App_cubit.dart';
import 'manager/app_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController animationController1;
  late Animation<Offset> slidingAnimation1;

  late AnimationController animationController2;
  late Animation<Offset> slidingAnimation2;

  @override
  void initState() {
    super.initState();
    animation1();
    animation2();
    context.read<SplashCubit>().startSplash();
  }

  animation1() {
    animationController1 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    slidingAnimation1 = Tween<Offset>(
      begin: const Offset(0, -5), 
      end: const Offset(0, 0),
    ).animate(animationController1);

    animationController1.forward();
  }

  animation2() {
    animationController2 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    slidingAnimation2 = Tween<Offset>(
      begin: const Offset(0, 5),
      end: const Offset(0, 0),
    ).animate(animationController2);

    animationController2.forward();
  }
  

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        if (state is SplashNavigateToHome) {
          Navigator.pushReplacementNamed(context, "homeScreen");
        }
      },
      child: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: SlideTransition(
                position: slidingAnimation1,
                child: const Text("Welcome"),
              ),
            ),
            Center(
              child: SlideTransition(
                position: slidingAnimation2,
                child: const Text("Read your book"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

