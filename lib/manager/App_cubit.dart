import 'package:animation/manager/app_state.dart';
import 'package:bloc/bloc.dart';


class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashInitial());

  void startSplash() {
    Future.delayed(const Duration(seconds: 6), () {
      emit(SplashNavigateToHome());
    });
  }
}