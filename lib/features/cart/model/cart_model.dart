import 'package:sweet_shop_c/core/api/endpoints.dart';

class CartModel {
  final String id;
  final String name;
  final String image;
  final dynamic price;

  CartModel(
      {required this.id,
      required this.name,
      required this.image,
      required this.price});

  Map<String, dynamic> toJson() {
    return {
      'id_pro': id,
      'name': name,
      'image': image,
      'price': price,
    };
  }
}
