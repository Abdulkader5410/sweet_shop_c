import 'package:dartz/dartz.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/features/category/data/model/categ_model.dart';
import 'package:sweet_shop_c/features/category/domain/dom_repo/cate_dom_repo.dart';
import 'package:sweet_shop_c/features/category/domain/entity/categ_res_entity.dart';

class GetAllCategUC {
  late final CategDomRepo categDomRepo;

  GetAllCategUC({required this.categDomRepo});

  Future<Either<Failure, CategResEntity>> call() async {
    return await categDomRepo.getAllCateg();
  }
}
