import 'package:dartz/dartz.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/features/category/data/model/categ_model.dart';
import 'package:sweet_shop_c/features/product/data/model/prod_model.dart';

abstract class CategDomRepo {
  Future<Either<Failure, CategResModel>> getAllCateg();
  Future<Either<Failure, DocCateg>> getOneCateg(String id);
  Future<Either<Failure, ProdResModel>> getTopProducts();
  // Future<Either<Failure, Unit>> updateCateg(int categId, String name);
  // Future<Either<Failure, Unit>> deleteCateg(int categId);
}
