// ignore_for_file: must_be_immutable

import 'package:sweet_shop_c/core/api/endpoints.dart';
import 'package:sweet_shop_c/features/signup/entity/signup_entity.dart';

class SignupModel extends SignupEntity {
  SignupModel({
    super.id,
    required super.password,
    required super.phone,
    required super.name,
    required super.email,
    super.isActive,
  });

  factory SignupModel.fromjson(Map<String, dynamic> jsonDate) {
    return SignupModel(
      id: jsonDate[ApiKey.id],
      name: jsonDate[ApiKey.name],
      isActive: jsonDate["isActive"],
      phone: jsonDate[ApiKey.phone],
      password: jsonDate[ApiKey.password],
      email: jsonDate[ApiKey.email],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      // 'id': ApiKey.id,
      'email': ApiKey.email,
      // password: ApiKey.password,
      'name': ApiKey.name,

      'phone': ApiKey.phone,
      'password': ApiKey.password,
    };
  }
}
