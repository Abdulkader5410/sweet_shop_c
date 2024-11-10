import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class DocCategEntity extends Equatable {
  String id;
  Map<String, dynamic> name;
  Map<String, dynamic> descreption;
  String image;

  DocCategEntity({
    required this.id,
    required this.name,
    required this.descreption,
    required this.image,
  });

  factory DocCategEntity.fromJson(Map<String, dynamic> json) {
    return DocCategEntity(
      id: json['_id'],
      name: json['name'],
      descreption: json['descreption'],
      image: json['image'],
    );
  }

  @override
  List<Object?> get props => [
        name,
        id,
        descreption,
        image,
      ];
}

class Name {
  final String ar;
  final String en;

  Name({required this.ar, required this.en});

  factory Name.fromJson(Map<String, dynamic> json) {
    return Name(ar: json['ar'], en: json['en']);
  }
}

class Descreption {
  final String ar;
  final String en;

  Descreption({required this.ar, required this.en});

  factory Descreption.fromJson(Map<String, dynamic> json) {
    return Descreption(ar: json['ar'], en: json['en']);
  }
}



