import 'package:equatable/equatable.dart';
import 'package:sweet_shop_c/features/category/data/model/categ_model.dart';
import 'package:sweet_shop_c/features/product/data/model/prod_model.dart';

// ignore: must_be_immutable
class ProdResEntity extends Equatable {
  String? status;
  int? results;
  dynamic doc;

  ProdResEntity(
      {required this.status, required this.results, required this.doc});

  @override
  List<Object?> get props => [results, status, doc];
}





