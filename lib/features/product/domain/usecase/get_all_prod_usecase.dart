import 'package:dartz/dartz.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/features/product/domain/dom_repo/prod_dom_repo.dart';
import 'package:sweet_shop_c/features/product/domain/entity/prod_res_entity.dart';

class GetAllProUC {
  late final ProdDomRepo prodDomRepo;

  GetAllProUC({required this.prodDomRepo});

  Future<Either<Failure, ProdResEntity>> call(String id) async {
    return await prodDomRepo.getAllProByGateg(id);
  }
}
