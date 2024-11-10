import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/core/strings/failure.dart';
import 'package:sweet_shop_c/features/category/domain/entity/categ_entity.dart';
import 'package:sweet_shop_c/features/category/domain/entity/categ_res_entity.dart';
import 'package:sweet_shop_c/features/category/domain/usecase/get_all_categ_usecase.dart';
import 'package:sweet_shop_c/features/product/domain/entity/prod_res_entity.dart';
import 'package:sweet_shop_c/features/product/domain/usecase/get_all_prod_usecase.dart';
import 'package:sweet_shop_c/features/product/domain/usecase/get_prod_details.dart';
import 'package:sweet_shop_c/features/product/presentation/bloc/prod%20bloc/prod_state.dart';

part 'prod_event.dart';

class ProdBloc extends Bloc<ProEvent, ProdState> {
  final GetAllProUC getAllProUC;
  final GetProdDetailsUC getProdDetailsUC;

  ProdBloc({required this.getAllProUC , required this.getProdDetailsUC}) : super(ProdInitial()) {
    on<ProEvent>((event, emit) async {
      if (event is GetProEvent) {
        emit(LoadingProdState());
        final allProducts = await getAllProUC(event.id);
        print("||||||||||||||||||||||||| $allProducts");
        allProducts.fold((failure) {
          print("FFFFFFFFF      $failure ");
          emit(ErrorProdState(errMsg: _mapFailureType(failure)));
        }, (pros) {
          print("CCCCCCCCCCC      $pros ");

          emit(LoadedAllProdState(prod: pros));
        });
      }
      if (event is GetProDetailsEvent) {
        emit(LoadingProdState());
        final oneProd = await getProdDetailsUC(event.id);
        print("||||||||||||||||||||||||| $oneProd");
        oneProd.fold((failure) {
          print("FFFFFFFFF      $failure ");
          emit(ErrorProdState(errMsg: _mapFailureType(failure)));
        }, (prod) {
          print("CCCCCCCCCCC      $prod ");

          emit(LoadedOneProdState(prod: prod));
        });
      }
    });
  }

  String _mapFailureType(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return SERVER_FAILURE_MESSAGE;

      case EmptyFailure:
        return SERVER_FAILURE_MESSAGE;

      case OfflineFailure:
        return SERVER_FAILURE_MESSAGE;

      default:
        return "Unexpcted Error";
    }
  }
}
