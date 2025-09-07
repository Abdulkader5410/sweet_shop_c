part of 'cart_cubit.dart';

sealed class CartState extends Equatable {
  const CartState();

  @override
  List<Object> get props => [];
}

final class CartInitial extends CartState {}

final class CartLoading extends CartState {}

final class CartSuccess extends CartState {
  const CartSuccess();
}

final class CartLoaded extends CartState {
  final List<Map<String, dynamic>>? cart;

  const CartLoaded({required this.cart});
  @override
  List<Object> get props => [cart!];
}



final class CartFailure extends CartState {
  final String errMsg;

  const CartFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}

final class QunLoading extends CartState {}

final class QunSuccess extends CartState {
  final int qun;

  const QunSuccess({required this.qun});
  @override
  List<Object> get props => [qun];
}

final class QunFailure extends CartState {
  final String errMsg;

  const QunFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}

final class PriceLoading extends CartState {}

final class PriceSuccess extends CartState {
  final double pirce;

  const PriceSuccess({required this.pirce});
  @override
  List<Object> get props => [pirce];
}

final class PriceFailure extends CartState {
  final String errMsg;

  const PriceFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}
