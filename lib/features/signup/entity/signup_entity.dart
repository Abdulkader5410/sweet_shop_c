// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';

class SignupEntity extends Equatable {
  int? id;
  final String password;
  final String name;
  final String phone;
  final String email;
  String? isActive;

  SignupEntity(
      {required this.name,
      this.id,
      required this.password,
      required this.email,
      this.isActive,
      required this.phone});
  @override
  List<Object?> get props => [
        id,
        phone,
        password,
        name,
        phone,
        isActive,
      ];
}
