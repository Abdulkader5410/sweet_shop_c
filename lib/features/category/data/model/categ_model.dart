import 'package:sweet_shop_c/features/category/domain/entity/categ_entity.dart';
import 'package:sweet_shop_c/features/category/domain/entity/categ_res_entity.dart';

// ignore: must_be_immutable
class DocCateg extends DocCategEntity {
  DocCateg({
    required super.name,
    required super.descreption,
    required super.id,
    required super.image,
  });

  factory DocCateg.fromjson(Map<String, dynamic> jsonCateg) {
    return DocCateg(
      id: jsonCateg['_id'],
      name: jsonCateg['name'],
      image: jsonCateg['image'],
      descreption: jsonCateg['descreption'],
    );
  }
}

class CategResModel extends CategResEntity {
  CategResModel(
      {required super.doc, required super.results, required super.status});
  factory CategResModel.fromjson(Map<String, dynamic> jsonCateg) {
    return CategResModel(
      doc: (jsonCateg['doc'] as List).map((e) => DocCateg.fromjson(e)).toList(),
      results: jsonCateg['results'],
      status: jsonCateg['status'],
    );
  }
}
