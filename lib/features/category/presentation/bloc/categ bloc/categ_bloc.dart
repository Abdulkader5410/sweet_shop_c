import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/core/strings/failure.dart';
import 'package:sweet_shop_c/features/category/domain/entity/categ_res_entity.dart';
import 'package:sweet_shop_c/features/category/domain/usecase/get_all_categ_usecase.dart';

part 'categ_event.dart';
part 'categ_state.dart';

class CategBloc extends Bloc<CategEvent, CategState> {
  final GetAllCategUC getAllCategUC;

  CategBloc({required this.getAllCategUC}) : super(CategInitial()) {
    on<CategEvent>((event, emit) async {
      if (event is GetCategEvent) {
        emit(LoadingCategState());
        final allCategs = await getAllCategUC();
        print("||||||||||||||||||||allCategs $allCategs");
        allCategs.fold((failure) {
          print("FFFFFFFFF      $failure ");
          emit(ErrorCategState(errMsg: _mapFailureType(failure)));
        }, (categs) {
          log("CATEG >>>> $categs");

          emit(LoadedCategState(categs: categs));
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
