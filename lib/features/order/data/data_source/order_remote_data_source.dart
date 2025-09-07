
import 'package:sweet_shop_c/core/api/dio_consumer.dart';
import 'package:sweet_shop_c/core/api/endpoints.dart';
import 'package:sweet_shop_c/core/exception/server_exception.dart';
import 'package:sweet_shop_c/features/category/data/model/categ_model.dart';
import 'package:sweet_shop_c/features/order/data/model/order_model.dart';
import 'package:sweet_shop_c/features/product/data/model/prod_model.dart';

abstract class OrderRemoteDataSource {
  Future<CategResModel> getAllCateg();
  Future<OrderResModel> getOrderDetailes(String id);
  Future<ProdResModel> getTopProducts();
  Future<OrderResModel?> getAllOrders();
  // Future<Unit> updateCateg(int categId, String name);
  // Future<Unit> deleteCateg(int categId);
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  DioConsumer dio;

  OrderRemoteDataSourceImpl({required this.dio});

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
  Future<OrderResModel?> getAllOrders() async {
    dynamic response;
    print("Enter to method");
    try {
      print("Enter try");
      response = await dio.get(EndPoints.baseUrl + EndPoints.myAllOrder);

      print("RESPONSE  ::  $response");

      if (response != null) {
        OrderResModel orders = OrderResModel.fromjson(response);

        print("ORDERS  ::  $orders");

        return Future.value(orders);
      }
      else {
        return null;
      }
    } on ServerException catch (e) {
      throw ServerException(errorModel: e.errorModel);
    }
  }

  @override
  Future<OrderResModel> getOrderDetailes(String id) async {
    try {
      final response =
          await dio.get("${EndPoints.baseUrl}${EndPoints.order}$id");

      var order = response.map<DocOrder>((order) => DocOrder.fromjson(order));
      return Future.value(order);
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

      print("RESPONSE TOP PRODS  ::  $response");

      ProdResModel products = ProdResModel.fromjson(response);
      print("TOP ProdResModel  ::  $products");

      return Future.value(products);
    } on ServerException catch (e) {
      throw ServerException(errorModel: e.errorModel);
    }
  }

}
