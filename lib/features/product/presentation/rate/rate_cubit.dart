import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:sweet_shop_c/core/api/api_consumer.dart';
import 'package:sweet_shop_c/core/api/endpoints.dart';
import 'package:sweet_shop_c/core/errors/exceptions.dart';

part 'rate_state.dart';

class RateCubit extends Cubit<RateState> {
  RateCubit({required this.api}) : super(RateInitial());

  ApiConsumer api;

  rateProd(double rating, String rev, var prodId) async {
    try {
      emit(LoadingRateProdState());

      final body = {
        ApiKey.review: rev,
        ApiKey.rating: rating,
        ApiKey.product: prodId,
      };

      final response =
          await api.post(EndPoints.baseUrl + EndPoints.review, data: body);

      print("response  >>>>>>>>>>>>>>>>>>  $response");

      emit(successRateRateState(msg: 'Rated Successfully'));
    } on ServerDioException catch (e) {
      log("ABD");
      emit(ErrorRateRateState(errMsg: e.errorModel.msg));
    }
  }
}
