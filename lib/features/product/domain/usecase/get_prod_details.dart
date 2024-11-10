import 'package:dartz/dartz.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/features/category/domain/dom_repo/cate_dom_repo.dart';
import 'package:sweet_shop_c/features/category/domain/entity/categ_entity.dart';
import 'package:sweet_shop_c/features/product/domain/dom_repo/prod_dom_repo.dart';
import 'package:sweet_shop_c/features/product/domain/entity/prod_entity.dart';
import 'package:sweet_shop_c/features/product/domain/entity/prod_res_entity.dart';

class GetProdDetailsUC {
  late final ProdDomRepo prodDomRepo;

  GetProdDetailsUC({required this.prodDomRepo});

  Future<Either<Failure, ProdResEntity>> call(String name) async {
    return await prodDomRepo.getProDetails(name);
  }
}
