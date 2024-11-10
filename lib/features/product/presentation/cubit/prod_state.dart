
import 'package:equatable/equatable.dart';

sealed class ProdState extends Equatable {
  const ProdState();

  @override
  List<Object> get props => [];
}

final class ProdInitial extends ProdState {}
