import 'package:equatable/equatable.dart';
import 'package:sweet_shop_c/features/category/data/model/categ_model.dart';

// ignore: must_be_immutable
class CategResEntity extends Equatable {
  String? status;
  int? results;
  List<DocCateg>? doc;

  CategResEntity(
      {required this.status, required this.results, required this.doc});

  @override
  List<Object?> get props => [results, status, doc];
}
