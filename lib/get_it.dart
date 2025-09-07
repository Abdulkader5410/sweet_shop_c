import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sweet_shop_c/core/api/dio_consumer.dart';
import 'package:sweet_shop_c/core/network/network_info.dart';
import 'package:sweet_shop_c/features/category/data/data_repo/categ_data_repo.dart';
import 'package:sweet_shop_c/features/category/data/data_source/categ_remote_data_source.dart';
import 'package:sweet_shop_c/features/category/domain/dom_repo/cate_dom_repo.dart';
import 'package:sweet_shop_c/features/category/domain/usecase/get_one_categ_usecase.dart';
import 'package:sweet_shop_c/features/category/domain/usecase/get_top_prod_usecase.dart';
import 'package:sweet_shop_c/features/category/presentation/bloc/categ%20bloc/categ_bloc.dart';
import 'package:sweet_shop_c/features/order/data/data_repo/order_data_repo.dart';
import 'package:sweet_shop_c/features/order/data/data_source/order_remote_data_source.dart';
import 'package:sweet_shop_c/features/order/domain/dom_repo/order_dom_repo.dart';
import 'package:sweet_shop_c/features/order/domain/usecase/get_all_order_usecase.dart';
import 'package:sweet_shop_c/features/product/data/data_repo/prod_data_repo.dart';
import 'package:sweet_shop_c/features/product/data/data_source/prod_remote_data_source.dart';
import 'package:sweet_shop_c/features/product/domain/dom_repo/prod_dom_repo.dart';
import 'package:sweet_shop_c/features/product/domain/usecase/get_all_prod_usecase.dart';
import 'package:sweet_shop_c/features/product/domain/usecase/get_prod_details.dart';
import 'package:sweet_shop_c/features/product/presentation/bloc/prod%20bloc/prod_bloc.dart';
import 'package:sweet_shop_c/features/signup/cubit/signup%20cubit/signup_cubit.dart';

import 'features/category/domain/usecase/get_all_categ_usecase.dart';
import 'features/category/presentation/bloc/top prod bloc/top_prod_bloc.dart';
import 'features/order/presentation/bloc/order bloc/order_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // bloc

  sl.registerFactory(() => SignupCubit(sl()));
  // sl.registerFactory(() => ProfileBloc(getUserProfileUC: sl()));
  sl.registerFactory(() => CategBloc(getAllCategUC: sl()));
  sl.registerFactory(() => ProdBloc(getAllProUC: sl(), getProdDetailsUC: sl()));
  sl.registerFactory(() => TopProdBloc(getTopProductsUC: sl()));
  sl.registerFactory(() => OrderBloc(getAllOrdersUC: sl()));
  // sl.registerFactory(() => ProductsBloc(getproductsUC: sl()));
  // sl.registerFactory(() => SignUpBloc(signUpUserUC: sl()));
  // sl.registerFactory(() => ProDetailsBloc(getProDetailsUC: sl()));

//usecase

  // sl.registerFactory(() => SignUpUserUC(signupDomRepo: sl()));
  // sl.registerFactory(() => DeleteAccountUC(userDomRepo: sl()));
  // sl.registerFactory(() => GetUserProfileUC(userDomRepo: sl()));

  sl.registerFactory(() => GetAllCategUC(categDomRepo: sl()));
  sl.registerFactory(() => GetOneCategeUC(categDomRepo: sl()));
  sl.registerFactory(() => GetProdDetailsUC(prodDomRepo: sl()));
  sl.registerFactory(() => GetAllProUC(prodDomRepo: sl()));
  sl.registerFactory(() => GetTopProductsUC(categDomRepo: sl()));
  sl.registerFactory(() => GetAllOrdersUC(ordersDomRepo: sl()));
  // sl.registerFactory(() => DeleteCategUC(categDomRepo: sl()));
  // sl.registerFactory(() => CreateCategUC(categDomRepo: sl()));
  // sl.registerFactory(() => UpdateCategUC(categDomRepo: sl()));

  // sl.registerFactory(() => GetProductsUC(progDomRepo: sl()));

  // sl.registerFactory(() => SignUpUserUC(signupDomRepo: sl()));

  // sl.registerFactory(() => GetProDetailsUC(proDetailsDomRepo: sl()));

  // sl.registerFactory(() => GetCartUC(cartDomRepo: sl()));

// //repo

  // sl.registerFactory<SignUpDomRepo>(
      // () => SignUpDataRepo(networkinfo: sl(), remoteDataSource: sl()));

  sl.registerFactory<CategDomRepo>(
      () => CategDataRepo(networkinfo: sl(), remoteDataSource: sl()));

  sl.registerFactory<ProdDomRepo>(
      () => ProdDataRepo(networkinfo: sl(), remoteDataSource: sl()));

  sl.registerFactory<OrderDomRepo>(
      () => OrderDataRepo(networkinfo: sl(), remoteDataSource: sl()));

  // sl.registerFactory<ProductsDomRepo>(
  // () => ProductsDataRepo(networkinfo: sl(), remoteDataSource: sl()));

  // sl.registerFactory<SignUpDomRepo>(() => SignUpDataRepo(
  // networkinfo: sl(), remoteDataSource: sl(), localDataSource: sl()));

  // sl.registerFactory<ProDetailsDomRepo>(() => ProDetailsDataRepo(
  //       networkinfo: sl(),
  //       remoteDataSource: sl(),
  //     ));

  // sl.registerFactory<CartDomRepo>(() => CartDataRepo(
  //       networkinfo: sl(),
  //       remoteDataSource: sl(),
  //     ));

//   //datasource

  sl.registerFactory<DioConsumer>(() => DioConsumer(dio: sl()));

  // sl.registerFactory<SignUpRemoteDataSource>(
  //     () => SignUpRemoteDataSourceImpl(dio: sl()));

  sl.registerFactory<CategRemoteDataSource>(
      () => CategRemoteDataSourceImpl(dio: sl()));

  sl.registerFactory<ProdRemoteDataSource>(
      () => ProdRemoteDataSourceeImpl(dio: sl()));

  sl.registerFactory<OrderRemoteDataSource>(
      () => OrderRemoteDataSourceImpl(dio: sl()));

  // sl.registerFactory<UserLocalDataSource>(
  // () => UserLocalDataSourceImpl(sp: sl()));

  // sl.registerFactory<ProductsRemoteDataSource>(
  //     () => ProductsRemoteDataSourceImpl(dio: sl()));

  // sl.registerFactory<SignUpRemoteDataSource>(
  //     () => SignUpRemoteDataSourceImpl(dio: sl()));

  // sl.registerFactory<SignUpLocalDataSource>(
  //     () => SignUpLocalDataSourceImpl(sp: sl()));

  // sl.registerFactory<ProDetailsRemoteDataSource>(
  // () => ProDetailsRemoteDataSourceImpl(dio: sl()));

  // sl.registerFactory<CartRemoteDataSource>(
  // () => CartRemoteDataSourceImpl(dio: sl()));

//   //// core

  sl.registerFactory<Networkinfo>(() => NetworkinfoImpl(netCheck: sl()));

  // external

  SharedPreferences sp = await SharedPreferences.getInstance();
  sl.registerFactory(() => sp);

  sl.registerFactory(() => InternetConnectionChecker.createInstance());

  sl.registerFactory(() => Dio());
}
