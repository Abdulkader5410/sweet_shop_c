import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sweet_shop_c/core/api/api_consumer.dart';
import 'package:sweet_shop_c/core/api/endpoints.dart';
import 'package:sweet_shop_c/core/errors/exceptions.dart';

part 'order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  OrderCubit(this.api) : super(OrderInitial());

  ApiConsumer api;

  TextEditingController noteCon = TextEditingController();

  Future<dynamic> addLocation(double long, double lang) async {
    try {
      final body = {"Longitude": long, "Latitude": lang};

      Map<String, dynamic> response =
          await api.post(EndPoints.baseUrl + EndPoints.location, data: body);

      print("response location ::: >>> ${response['doc']['Longitude']}");

      return response['doc']['_id'];
    } catch (e) {
      log(e.toString());
    }
  }

  Future<bool> placeOrder(
      {required List<Map<String, dynamic>> cart,
      required double? longitude,
      required double? latitude,
      required Map<String, dynamic> paidWay,
      required bool withD}) async {
    print('''  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXxx      
$cart $longitude $latitude $paidWay $withD
''');

    String? idLocation;

    if (longitude == null && latitude == null) {
    } else {
      idLocation = await addLocation(longitude!, latitude!);
    }
  

    try {
      emit(OrderLoading());

      final body = {
        "cart": cart,
        "location": idLocation,
        "paidstatus": paidWay,
        "withDelivery": withD,
      };

      print("    BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB    $body");

      final response =
          await api.post(EndPoints.baseUrl + EndPoints.order, data: body);

      print(
          "RRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRR  >>>>>>>>>>>>>>>>>>  $response");

      emit(OrderSuccess());
      return true;
    } on ServerDioException catch (e) {
      log("ABD");
      emit(OrderFailure(errMsg: e.errorModel.msg));
      return false;
    }
  }

  void addNote({
    required String idOrder,
    required String img,
  }) async {
    try {
      emit(NoteLoading());

      final body = {
        "description": noteCon.text,
        "image": await MultipartFile.fromFile(img,
            filename: img.split('/').last.toString()),
        "quantity": 1
      };

      final response = await api.post(
          isFormData: true,
          "${EndPoints.baseUrl}${EndPoints.order}$idOrder/extensions",
          data: body);

      emit(NoteSuccess());
    } on ServerDioException catch (e) {
      log("ABD");
      emit(NoteFailure(errMsg: e.errorModel.msg));
    }
  }
}





//one order
// {
//     "cart":[
//         {"product":"6734f5b722775469b65150d0","quantity":1,"price":100}
//         {"product":"6734f5b722775469b65150d1","quantity":2,"price":200}
//         {"product":"6734f5b722775469b65150d2","quantity":3,"price":300}
//     ],
//     "location":"6803717f0deae414734ed7f6",  
//      "paidstatus":{"ar":"سيريتل","en":"SYRIATEL"},
//     "withDelivery":false
// }