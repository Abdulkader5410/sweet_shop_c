import 'package:dartz/dartz.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/features/order/domain/dom_repo/order_dom_repo.dart';
import 'package:sweet_shop_c/features/order/domain/entity/order_entity.dart';
import 'package:sweet_shop_c/features/order/domain/entity/order_res_entity.dart';

class GetOrderDetailesUC {
  late final OrderDomRepo orderDomRepo;

  GetOrderDetailesUC({required this.orderDomRepo});

  Future<Either<Failure, OrderResEntity>> call(String id) async {
    return await orderDomRepo.getOrderDetailes(id);
  }
}