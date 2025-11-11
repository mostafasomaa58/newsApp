part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

class HomeInitial extends HomeState {}

class GetArticalesLoading extends HomeState{}
class GetArticalesError extends HomeState{}
class GetArticalesSuccess extends HomeState{}

