import 'package:dartz/dartz.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/core/errors/exceptions.dart';
import 'package:sweet_shop_c/core/network/network_info.dart';
import 'package:sweet_shop_c/features/category/data/data_source/categ_remote_data_source.dart';
import 'package:sweet_shop_c/features/category/data/model/categ_model.dart';
import 'package:sweet_shop_c/features/category/domain/dom_repo/cate_dom_repo.dart';
import 'package:sweet_shop_c/features/product/data/data_source/prod_remote_data_source.dart';
import 'package:sweet_shop_c/features/product/data/model/prod_model.dart';
import 'package:sweet_shop_c/features/product/domain/dom_repo/prod_dom_repo.dart';
import 'package:sweet_shop_c/features/profile/model/profile_response_model.dart';

class ProdDataRepo extends ProdDomRepo {
  final ProdRemoteDataSource remoteDataSource;
  final Networkinfo networkinfo;

  ProdDataRepo({
    required this.networkinfo,
    required this.remoteDataSource,
  });

  // @override
  // Future<Either<Failure, Unit>> deleteCateg(int categId) async {
  //   // if (await networkinfo.isConnected) {
  //     try {
  //       remoteDataSource.deleteCateg(categId);
  //       return const Right(unit);
  //     } on ServerException {
  //       return Left(ServerFailure());
  //     }
  //   // } else {
  //   //   return Left(OfflineFailure());
  //   // }
  // }

  @override
  Future<Either<Failure, ProdResModel>> getAllProByGateg(String id) async {
    // if (await networkinfo.isConnected) {
      try {
        final remotepros = await remoteDataSource.getAllProByCateg(id);

        return Right(remotepros);
      } on ServerDioException {
        return Left(ServerFailure());
      }
    // } else {
    //   return Left(EmptyFailure());
    // }
  }

  @override
  Future<Either<Failure, ProdResModel>> getProDetails(String id) async {
    // if (await networkinfo.isConnected) {
      try {
        final remoteCateg = await remoteDataSource.getProDetails(id);

        return Right(remoteCateg);
      } on ServerDioException {
        return Left(ServerFailure());
      }
    // } else {
    //   return Left(EmptyFailure());
    // }
  }

  // @override
  // Future<Either<Failure, Unit>> createCateg(CategEntity categEntity) async {
  //   final categModel = CategModel(
  //     name: categEntity.name,
  //     slug: categEntity.slug,

  //   );

  //   if (await networkinfo.isConnected) {
  //     try {
  //       remoteDataSource.createCateg(categModel);
  //       return const Right(unit);
  //     } on ServerException {
  //       return Left(ServerFailure());
  //     }
  //   } else {
  //     return Left(OfflineFailure());
  //   }
  // }

  // @override
  // Future<Either<Failure, Unit>> updateCateg(int categId, String name) async {


  //   if (await networkinfo.isConnected) {
  //     try {
  //       remoteDataSource.updateCateg(categId, name);
  //       return const Right(unit);
  //     } on ServerException {
  //       return Left(ServerFailure());
  //     }
  //   } else {
  //     return Left(OfflineFailure());
  //   }
  // }
}
