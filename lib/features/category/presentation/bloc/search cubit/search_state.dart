part of 'search_cubit.dart';

sealed class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object> get props => [];
}

final class SearchInitial extends SearchState {}

final class SearchLoading extends SearchState {}

final class SearchSuccess extends SearchState {
  final dynamic sear;

  const SearchSuccess({required this.sear});
  @override
  List<Object> get props => [sear];
}

final class SearchFailure extends SearchState {
  final String errMsg;

  const SearchFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}
