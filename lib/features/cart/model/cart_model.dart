class CartModel {
  final String id;
  final String usderId;
  final String name;
  final String image;
  final dynamic price;
  final String size;

  CartModel({
    required this.id,
    required this.usderId,
    required this.name,
    required this.image,
    required this.price,
    required this.size,
  });

  Map<String, dynamic> toJson() {
    return {
      'id_pro': id,
      'user_id': usderId,
      'name': name,
      'image': image,
      'price': price,
      'size': size,
    };
  }
}
