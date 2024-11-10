import 'package:dartz/dartz.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/features/product/data/model/prod_model.dart';
import 'package:sweet_shop_c/features/profile/model/profile_response_model.dart';

abstract class ProdDomRepo {
  Future<Either<Failure, ProdResModel>> getAllProByGateg(String id);
  Future<Either<Failure, ProdResModel>> getProDetails(String id);
  // Future<Either<Failure, Unit>> createCateg(CategEntity categEntity);
  // Future<Either<Failure, Unit>> updateCateg(int categId, String name);
  // Future<Either<Failure, Unit>> deleteCateg(int categId);
}
