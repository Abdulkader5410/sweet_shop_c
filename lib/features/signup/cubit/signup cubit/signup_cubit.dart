import 'dart:developer';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sweet_shop_c/core/api/api_consumer.dart';
import 'package:sweet_shop_c/core/api/endpoints.dart';
import 'package:sweet_shop_c/core/errors/exceptions.dart';
import 'package:sweet_shop_c/features/signup/cubit/signup%20cubit/signup_state.dart';
import 'package:sweet_shop_c/features/signup/model/signup_model.dart';

class SignupCubit extends Cubit<SignupState> {
  SignupCubit(this.api) : super(SignupInitial());

  ApiConsumer api;
  GlobalKey<FormState> sigupForm = GlobalKey();
  TextEditingController passController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();

  String? phoneNumber;
  // String? name;
  // String? email;
  // String? pass;

  SignupModel? signupModel;

  signup() async {
    try {
      emit(SignupLoading());

      if (sigupForm.currentState!.validate()) {
        sigupForm.currentState!.save();

        final body = {
          ApiKey.password: passController.text,
          ApiKey.phone: phoneNumber,
          ApiKey.name: nameController.text,
          ApiKey.email: emailController.text,
        };

        final response =
            await api.post(EndPoints.baseUrl + EndPoints.signup, data: body);

        print("response  >>>>>>>>>>>>>>>>>>  $response");

        // signInModel = SignInModel.fromjson(response);

        // final decodedToken = JwtDecoder.decode(signInModel!.accessToken!);

        // print("decodedToken : ${decodedToken['userId']}");

        print("TOKEN  :::  ${response['token']}");

        SharedPreferences sharedPreferences =
            await SharedPreferences.getInstance();

        sharedPreferences.setString("token", response['token']);
        // sharedPreferences.setString("name", response['name']);

        // sharedPreferences.setString("refresh_token", response['refresh_token']);

        emit(SignupSuccess());
      } else {
        emit(const SignupFailure(errMsg: "Check on fields !!"));
      }
    } on ServerDioException catch (e) {
      log("ABD");
      emit(SignupFailure(errMsg: e.errorModel.msg));
    }
  }
}
