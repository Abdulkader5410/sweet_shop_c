import 'package:dartz/dartz.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/core/errors/exceptions.dart';
import 'package:sweet_shop_c/core/network/network_info.dart';
import 'package:sweet_shop_c/features/category/data/model/categ_model.dart';
import 'package:sweet_shop_c/features/order/data/data_source/order_remote_data_source.dart';
import 'package:sweet_shop_c/features/order/data/model/order_model.dart';
import 'package:sweet_shop_c/features/order/domain/dom_repo/order_dom_repo.dart';
import 'package:sweet_shop_c/features/product/data/model/prod_model.dart';

class OrderDataRepo extends OrderDomRepo {
  final OrderRemoteDataSource remoteDataSource;
  final Networkinfo networkinfo;

  OrderDataRepo({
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
  Future<Either<Failure, CategResModel>> getAllCateg() async {
    // if (await networkinfo.isConnected) {
    try {
      final remoteCategs = await remoteDataSource.getAllCateg();

      return Right(remoteCategs);
    } on ServerDioException {
      return Left(ServerFailure());
    }
    // } else {
    //   return Left(EmptyFailure());
    // }
  }

  @override
  Future<Either<Failure, OrderResModel>> getOrderDetailes(String id) async {
    if (await networkinfo.isConnected) {
      try {
        final remoteCateg = await remoteDataSource.getOrderDetailes(id);

        return Right(remoteCateg);
      } on ServerDioException {
        return Left(ServerFailure());
      }
    } else {
      return Left(EmptyFailure());
    }
  }

  @override
  Future<Either<Failure, ProdResModel>> getTopProducts() async {
    // if (await networkinfo.isConnected) {
    try {
      final remoteTopProd = await remoteDataSource.getTopProducts();

      return Right(remoteTopProd);
    } on ServerDioException {
      return Left(ServerFailure());
    }
    // } else {
    //   return Left(EmptyFailure());
    // }
  }
  
  @override
  Future<Either<Failure, OrderResModel?>> getAllOrders()async {
    //  if (await networkinfo.isConnected) {
      try {
        final remoteOrders = await remoteDataSource.getAllOrders();

        return Right(remoteOrders);
      } on ServerDioException {
        return Left(ServerFailure());
      }
    } 
    // else {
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
