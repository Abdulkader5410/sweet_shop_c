import 'package:dartz/dartz.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/features/category/domain/dom_repo/cate_dom_repo.dart';
import 'package:sweet_shop_c/features/category/domain/entity/categ_res_entity.dart';
import 'package:sweet_shop_c/features/product/domain/entity/prod_res_entity.dart';

class GetTopProductsUC {
  late final CategDomRepo categDomRepo;

  GetTopProductsUC({required this.categDomRepo});

  Future<Either<Failure, ProdResEntity>> call() async {
    return await categDomRepo.getTopProducts();
  }
}
