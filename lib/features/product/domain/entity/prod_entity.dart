import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  String id;
  Map<String, dynamic> name;
  Map<String, dynamic> description;
  Map<String, dynamic> flavor;
  String image;
  dynamic ratingsAverage;
  List<dynamic> size;


  // [{name: {ar: شوكولا, en: sweet}, description: {ar: ارغتلاغترات, en: vhvhvhjgv}, flavor: {ar: فريز, en: strawberry}, 
  //  image: http://localhost:7000/img/prodects/prodect-1731436984136.jpeg,
  //   size: [{ar: كبير, en: large, price: 1000, _id: 6733a1b8a63989379b6f79e7},
  //    {ar: وسط, en: medium, price: 800, _id: 6733a1b8a63989379b6f79e8}],
  //  ratingsAverage: 4.5}]

  ProductEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.flavor,
    required this.image,
    required this.ratingsAverage,
    required this.size,
  });

  factory ProductEntity.fromJson(Map<String, dynamic> json) {
    return ProductEntity(
      id: json['_id'],
      name: json['name'],
      description: json['description'],
      flavor: json['flavor'],
      image: json['image'],
      // size: (json['size'] as List).map((e) => Size.fromJson(e)).toList(),
      ratingsAverage: json['ratingsAverage'].toDouble(),
      size: json['size'],
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [
        name,
        id,
        description,
        flavor,
        ratingsAverage,
        // size,
        image,
      ];
}
