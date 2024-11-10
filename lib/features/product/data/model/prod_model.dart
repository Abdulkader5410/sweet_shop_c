import 'package:sweet_shop_c/features/product/domain/entity/prod_entity.dart';
import 'package:sweet_shop_c/features/product/domain/entity/prod_res_entity.dart';

// ignore: must_be_immutable
class DocProd extends ProductEntity {
  DocProd({
    required super.id,
    required super.name,
    required super.description,
    required super.flavor,
    required super.price,
    required super.ratingsAverage,
    required super.image,
    // required super.size,
  });

  factory DocProd.fromjson(Map<String, dynamic> jsonCateg) {
    return DocProd(
      id: jsonCateg['_id'],
      name: jsonCateg['name'],
      image: jsonCateg['image'],
      flavor: jsonCateg['flavor'],
      price: jsonCateg['price'],
      ratingsAverage: jsonCateg['ratingsAverage'],
      description: jsonCateg['description'],
      // size: jsonCateg['size'],
    );
  }
}

class ProdResModel extends ProdResEntity {
  ProdResModel(
      {required super.doc, required super.results, required super.status});
  factory ProdResModel.fromjson(Map<String, dynamic> jsonProd) {
    return ProdResModel(
      doc: jsonProd.containsKey('results')
          ? (jsonProd['doc'] as List).map((e) => DocProd.fromjson(e)).toList()
          : jsonProd['doc'],
      results: jsonProd['results'],
      status: jsonProd['status'],
    );
  }
}
