import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_c/core/api/api_consumer.dart';
import 'package:sweet_shop_c/core/api/endpoints.dart';
import 'package:sweet_shop_c/core/errors/exceptions.dart';
import 'package:sweet_shop_c/features/signup/cubit/signup%20cubit/signup_state.dart';
import 'package:sweet_shop_c/features/signup/model/signup_model.dart';
import 'package:sweet_shop_c/main.dart';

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

        sharedPreferences.setString("token", response['token']);
        sharedPreferences.setString("currentUser", response['user']['_id']);
        sharedPreferences.setString("name", response['user']['name']);

        print(
            "CURRENT USER IS >>>>>>>>>>>>>>>>>>  ${sharedPreferences.getString("currentUser")} ");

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
