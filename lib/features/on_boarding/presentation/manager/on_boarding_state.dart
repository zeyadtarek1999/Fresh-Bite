part of 'on_boarding_cubit.dart';

@immutable
abstract class OnBoardingState {}

class OnBoardingInitial extends OnBoardingState {}

class OnBoardingLoginState extends OnBoardingState {}

class OnBoardingRegisterState extends OnBoardingState {}

class OnBoardingGoToHomeState extends OnBoardingState {}
