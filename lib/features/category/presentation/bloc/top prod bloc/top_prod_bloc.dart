import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/core/strings/failure.dart';
import 'package:sweet_shop_c/features/category/domain/usecase/get_top_prod_usecase.dart';
import 'package:sweet_shop_c/features/product/domain/entity/prod_res_entity.dart';
part 'top_prod_event.dart';
part 'top_prod_state.dart';

class TopProdBloc extends Bloc<TopProdEvent, TopProdState> {
  final GetTopProductsUC getTopProductsUC;

  TopProdBloc({required this.getTopProductsUC}) : super(TopProdInitial()) {
    on<TopProdEvent>((event, emit) async {
      if (event is GetTopProdEvent) {
        emit(LoadingTopProdState());
        final topProds = await getTopProductsUC();
        print("||||||||||||||||||||allCategs $topProds");
        topProds.fold((failure) {
          print("FFFFFFFFF      $failure ");
          emit(ErrorTopProdState(errMsg: _mapFailureType(failure)));
        }, (topProds) {
          log("PRODS   >>>>>>   $topProds ");

          emit(LoadedTopProdState(topProds: topProds));
        });
      }
    });
  }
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
