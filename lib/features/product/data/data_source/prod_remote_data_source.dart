import 'package:sweet_shop_c/core/api/dio_consumer.dart';
import 'package:sweet_shop_c/core/api/endpoints.dart';
import 'package:sweet_shop_c/core/exception/server_exception.dart';
import 'package:sweet_shop_c/features/category/data/model/categ_model.dart';
import 'package:sweet_shop_c/features/product/data/model/prod_model.dart';
import 'package:sweet_shop_c/features/profile/model/profile_response_model.dart';

abstract class ProdRemoteDataSource {
  Future<ProdResModel> getAllProByCateg(String id);
  Future<ProdResModel> getProDetails(String name);
  // Future<Unit> createCateg(CategResModel CategResModel);
  // Future<Unit> updateCateg(int categId, String name);
  // Future<Unit> deleteCateg(int categId);
}

class ProdRemoteDataSourceeImpl implements ProdRemoteDataSource {
  DioConsumer dio;

  ProdRemoteDataSourceeImpl({required this.dio});

  @override
  Future<ProdResModel> getAllProByCateg(String id) async {
    print("Enter to method");
    try {
      print("Enter try");
      final response = await dio.get(EndPoints.baseUrl + EndPoints.products,
          queryParms: {EndPoints.category: id});

      ProdResModel products = ProdResModel.fromjson(response);

      return Future.value(products);
    } on ServerException catch (e) {
      throw ServerException(errorModel: e.errorModel);
    }
  }

  @override
  Future<ProdResModel> getProDetails(String id) async {
    try {
      final response =
          await dio.get("${EndPoints.baseUrl}${EndPoints.products}/$id");

      print("RESPONSE  ::  $response");

      ProdResModel proDetails = ProdResModel.fromjson(response);

      print("proDetails  ::  $proDetails");

      return Future.value(proDetails);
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
