part of 'order_cubit.dart';

sealed class OrderState extends Equatable {
  const OrderState();

  @override
  List<Object> get props => [];
}

final class OrderInitial extends OrderState {}

final class OrderLoading extends OrderState {}

final class OrderSuccess extends OrderState {}

final class OrderFailure extends OrderState {
  final String errMsg;

  const OrderFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}

final class NoteLoading extends OrderState {}

final class NoteSuccess extends OrderState {}

final class NoteFailure extends OrderState {
  final String errMsg;

  const NoteFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}
