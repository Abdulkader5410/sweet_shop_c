import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  String id;
  Map<String, dynamic> name;
  Map<String, dynamic> description;
  Map<String, dynamic> price;
  Map<String, dynamic> flavor;
  String image;
  // List<Size> size;
  double ratingsAverage;

  ProductEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.flavor,
    required this.image,
    // required this.size,
    required this.ratingsAverage,
  });

  factory ProductEntity.fromJson(Map<String, dynamic> json) {
    return ProductEntity(
      id: json['_id'],
      name: json['name'],
      description: json['description'],
      price: json['price'],
      flavor: json['flavor'],
      image: json['image'],
      // size: (json['size'] as List).map((e) => Size.fromJson(e)).toList(),
      ratingsAverage: json['ratingsAverage'].toDouble(),
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [
        name,
        id,
        price,
        description,
        flavor,
        ratingsAverage,
        // size,
        image,
      ];
}

// class Name {
//   final String ar;
//   final String en;

//   Name({required this.ar, required this.en});

//   factory Name.fromJson(Map<String, dynamic> json) {
//     return Name(ar: json['ar'], en: json['en']);
//   }
// }

// class Description {
//   final String ar;
//   final String en;

//   Description({required this.ar, required this.en});

//   factory Description.fromJson(Map<String, dynamic> json) {
//     return Description(ar: json['ar'], en: json['en']);
//   }
// }

// class Price {
//   final String ar;
//   final String en;

//   Price({required this.ar, required this.en});

//   factory Price.fromJson(Map<String, dynamic> json) {
//     return Price(ar: json['ar'], en: json['en']);
//   }
// }



// class Size {
//   final String ar;
//   final String en;
//   final List<dynamic> enumValue;
//   final String id;

//   Size({
//     required this.ar,
//     required this.en,
//     required this.enumValue,
//     required this.id,
//   });

//   factory Size.fromJson(Map<String, dynamic> json) {
//     return Size(
//       ar: json['ar'],
//       en: json['en'],
//       enumValue: json['enum'],
//       id: json['_id'],
//     );
//   }
// }
