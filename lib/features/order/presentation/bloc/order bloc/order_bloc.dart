import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/core/strings/failure.dart';
import 'package:sweet_shop_c/features/order/domain/entity/order_res_entity.dart';
import 'package:sweet_shop_c/features/order/domain/usecase/get_all_order_usecase.dart';
import 'package:sweet_shop_c/features/order/domain/usecase/get_order_detailes_usecase.dart';

part 'order_event.dart';
part 'order_state1.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState1> {
  final GetAllOrdersUC getAllOrdersUC;

  OrderBloc({required this.getAllOrdersUC}) : super(OrderInitial()) {
    on<OrderEvent>((event, emit) async {
      if (event is GetOrderEvent) {
        emit(LoadingOrderState1());
        final orders = await getAllOrdersUC();
        print("||||||||||||||||||||orders $orders");
        orders.fold((failure) {
          print("FFFFFFFFF      $failure ");
          emit(ErrorOrderState1(errMsg: _mapFailureType(failure)));
        }, (orders) {
          log("order >>>> $orders");

          emit(LoadedOrderState1(orders: orders));
        });
      }
    });
  }

  String _mapFailureType(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return SERVER_FAILURE_MESSAGE;

      case EmptyFailure:
        return SERVER_FAILURE_MESSAGE;

      case OfflineFailure:
        return SERVER_FAILURE_MESSAGE;

      default:
        return "Unexpcted Error";
    }
  }
}
