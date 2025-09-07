import 'dart:developer';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_c/core/api/api_consumer.dart';
import 'package:sweet_shop_c/core/api/endpoints.dart';
import 'package:sweet_shop_c/core/errors/exceptions.dart';
import 'package:sweet_shop_c/features/category/data/model/categ_model.dart';
part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this.api) : super(SearchInitial());

  ApiConsumer api;

  GlobalKey<FormState> searchForm = GlobalKey();
  TextEditingController searchCon = TextEditingController();

  search(String word) async {
    try {
      emit(SearchLoading());

      final response = await api.get(
        "${EndPoints.baseUrl}products/search",
        queryParms: {"name": word},
        //feature?q=حلو
      );

      log("SEARCH RESPONSE ############################3 $response");

      emit(SearchSuccess(sear: response));
    } on ServerDioException catch (e) {
      log("ABD");
      emit(SearchFailure(errMsg: e.errorModel.msg));
    }
  }
}
