part of 'order_bloc.dart';

sealed class OrderState1 extends Equatable {
  const OrderState1();

  @override
  List<Object> get props => [];
}

final class OrderInitial extends OrderState1 {}

class LoadingOrderState1 extends OrderState1 {
  @override
  List<Object> get props => [];
}

class LoadedOrderState1 extends OrderState1 {
  final OrderResEntity? orders;

  const LoadedOrderState1({required this.orders});
  @override
  List<Object> get props => [];
}

class ErrorOrderState1 extends OrderState1 {
  final String errMsg;

  const ErrorOrderState1({required this.errMsg});
  @override
  List<Object> get props => [];
}
