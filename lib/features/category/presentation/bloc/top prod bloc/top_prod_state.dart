part of 'top_prod_bloc.dart';

sealed class TopProdState extends Equatable {
  const TopProdState();
  
  @override
  List<Object> get props => [];
}

final class TopProdInitial extends TopProdState {}


class LoadedTopProdState extends TopProdState {
  final ProdResEntity topProds;

  const LoadedTopProdState({required this.topProds});
  @override
  List<Object> get props => [];
}

class LoadingTopProdState extends TopProdState {
  @override
  List<Object> get props => [];
}

class ErrorTopProdState extends TopProdState {
  final String errMsg;

  const ErrorTopProdState({required this.errMsg});
  @override
  List<Object> get props => [];
}
