import 'package:equatable/equatable.dart';
import 'package:sweet_shop_c/features/product/domain/entity/prod_res_entity.dart';

sealed class ProdState extends Equatable {
  const ProdState();

  @override
  List<Object> get props => [];
}

final class ProdInitial extends ProdState {}

class LoadingProdState extends ProdState {
  @override
  List<Object> get props => [];
}

class LoadedAllProdState extends ProdState {
  final ProdResEntity prod;

  const LoadedAllProdState({required this.prod});
  @override
  List<Object> get props => [];
}


class LoadedOneProdState extends ProdState {
  final ProdResEntity prod;

  const LoadedOneProdState({required this.prod});
  @override
  List<Object> get props => [];
}

class ErrorProdState extends ProdState {
  final String errMsg;

  const ErrorProdState({required this.errMsg});
  @override
  List<Object> get props => [];
}
