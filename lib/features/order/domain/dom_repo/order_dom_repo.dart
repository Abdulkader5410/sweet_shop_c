import 'package:dartz/dartz.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/features/category/data/model/categ_model.dart';
import 'package:sweet_shop_c/features/order/data/model/order_model.dart';
import 'package:sweet_shop_c/features/product/data/model/prod_model.dart';

abstract class OrderDomRepo {
  Future<Either<Failure, CategResModel>> getAllCateg();
  Future<Either<Failure, OrderResModel>> getOrderDetailes(String id);
  Future<Either<Failure, OrderResModel?>> getAllOrders();
  Future<Either<Failure, ProdResModel>> getTopProducts();
  // Future<Either<Failure, Unit>> updateCateg(int categId, String name);
  // Future<Either<Failure, Unit>> deleteCateg(int categId);
}
