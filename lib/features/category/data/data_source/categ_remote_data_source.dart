import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:sweet_shop_c/core/api/dio_consumer.dart';
import 'package:sweet_shop_c/core/api/endpoints.dart';
import 'package:sweet_shop_c/core/exception/server_exception.dart';
import 'package:sweet_shop_c/features/category/data/model/categ_model.dart';
import 'package:sweet_shop_c/features/product/data/model/prod_model.dart';

abstract class CategRemoteDataSource {
  Future<CategResModel> getAllCateg();
  Future<DocCateg> getOneCateg(String name);
  Future<ProdResModel> getTopProducts();
  // Future<Unit> updateCateg(int categId, String name);
  // Future<Unit> deleteCateg(int categId);
}

class CategRemoteDataSourceImpl implements CategRemoteDataSource {
  DioConsumer dio;

  CategRemoteDataSourceImpl({required this.dio});

  @override
  Future<CategResModel> getAllCateg() async {
    print("Enter to method");
    try {
      print("Enter try");
      final response = await dio.get(EndPoints.baseUrl + EndPoints.categories);

      print("RESPONSE  ::  $response");

      CategResModel categs = CategResModel.fromjson(response);

      print("categs  ::  $categs");

      return Future.value(categs);
    } on ServerException catch (e) {
      throw ServerException(errorModel: e.errorModel);
    }
  }

  @override
  Future<DocCateg> getOneCateg(String id) async {
    try {
      final response =
          await dio.get("${EndPoints.baseUrl}${EndPoints.categories}$id");

      var categ = response.map<DocCateg>((categ) => DocCateg.fromjson(categ));
      return Future.value(categ);
    } on ServerException catch (e) {
      throw ServerException(errorModel: e.errorModel);
    }
  }

  @override
  Future<ProdResModel> getTopProducts() async {
    print("Enter to method");
    try {
      print("Enter try");
      final response = await dio.get(EndPoints.baseUrl + EndPoints.products,
          queryParms: {'ratingsAverage[gte]': 4, 'ratingsAverage[lte]': 5});

      ProdResModel products = ProdResModel.fromjson(response);

      return Future.value(products);
    } on ServerException catch (e) {
      throw ServerException(errorModel: e.errorModel);
    }
  }

  // @override
  // Future<Unit> createCateg(CategResModel CategResModel) async {
  //   try {
  //     final body = {ApiKey.name: CategResModel.name};

  //     await dio.post("${EndPoints.baseUrl}${EndPoints.categories}/",
  //         data: body);

  //     return Future.value(unit);
  //   } on DioException catch (e) {
  //     handleEx(e);
  //     return Future(() => unit);
  //   }
  // }

  // @override
  // Future<Unit> updateCateg(int categId, String name) async {
  //   try {
  //     final body = {
  //       ApiKey.name: name,
  //     };

  //     await dio.put("${EndPoints.baseUrl}${EndPoints.categories}$categId",
  //         data: body);

  //     return Future.value(unit);
  //   } on DioException catch (e) {
  //     handleEx(e);
  //     return Future(() => unit);
  //   }
  // }

  // @override
  // Future<Unit> deleteCateg(int categId) async {
  //   try {
  //     await dio.delete("${EndPoints.baseUrl}${EndPoints.categories}$categId");
  //     return Future(() => unit);
  //   } on DioException catch (e) {
  //     handleEx(e);
  //     return Future(() => unit);
  //   }
  // }
}
