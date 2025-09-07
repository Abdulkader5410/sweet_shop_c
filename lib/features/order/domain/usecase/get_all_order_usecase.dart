import 'package:dartz/dartz.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/features/order/domain/dom_repo/order_dom_repo.dart';
import 'package:sweet_shop_c/features/order/domain/entity/order_res_entity.dart';

class GetAllOrdersUC {
  late final OrderDomRepo ordersDomRepo;

  GetAllOrdersUC({required this.ordersDomRepo});

  Future<Either<Failure, OrderResEntity?>> call() async {
    return await ordersDomRepo.getAllOrders();
  }
}
