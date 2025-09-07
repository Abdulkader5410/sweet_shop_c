part of 'rate_cubit.dart';

sealed class RateState extends Equatable {
  const RateState();

  @override
  List<Object> get props => [];
}

final class RateInitial extends RateState {}

class LoadingRateProdState extends RateState {
  @override
  List<Object> get props => [];
}

class successRateRateState extends RateState {
  final String msg;

  const successRateRateState({required this.msg});
  @override
  List<Object> get props => [];
}

class ErrorRateRateState extends RateState {
  final String errMsg;

  const ErrorRateRateState({required this.errMsg});
  @override
  List<Object> get props => [];
}
