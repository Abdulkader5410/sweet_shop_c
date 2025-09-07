// ignore_for_file: must_be_immutable

part of 'prod_bloc.dart';

sealed class ProEvent extends Equatable {
  const ProEvent();

  @override
  List<Object> get props => [];
}

class GetProEvent extends ProEvent {
  String id;

  GetProEvent({required this.id});

  @override
  List<Object> get props => [];
}

class GetProDetailsEvent extends ProEvent {
  String id;

  GetProDetailsEvent({required this.id});
  @override
  List<Object> get props => [];
}
