import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sweet_shop_c/core/api/dio_consumer.dart';
import 'package:sweet_shop_c/core/app_theme/theme%20bloc/theme_bloc.dart';
import 'package:sweet_shop_c/core/app_theme/theme%20bloc/theme_event.dart';
import 'package:sweet_shop_c/core/app_theme/theme%20bloc/theme_state.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/database/db.dart';
import 'package:sweet_shop_c/core/network/network_info.dart';
import 'package:sweet_shop_c/features/cart/cart%20cubit/cart_cubit.dart';
import 'package:sweet_shop_c/features/cart/pages/cart_page.dart';
import 'package:sweet_shop_c/features/category/presentation/bloc/categ%20bloc/categ_bloc.dart';
import 'package:sweet_shop_c/features/category/presentation/bloc/search%20cubit/search_cubit.dart';
import 'package:sweet_shop_c/features/category/presentation/bloc/top%20prod%20bloc/top_prod_bloc.dart';
import 'package:sweet_shop_c/features/home/cubit/nav%20cubit/nav_cubit.dart';
import 'package:sweet_shop_c/features/home/page/home_page.dart';
import 'package:sweet_shop_c/features/order/presentation/bloc/order%20bloc/order_bloc.dart';
import 'package:sweet_shop_c/features/order/presentation/bloc/ordercubit/order_cubit.dart';
import 'package:sweet_shop_c/features/order/presentation/ui/screens/all_orders_page.dart';
import 'package:sweet_shop_c/features/product/presentation/bloc/prod%20bloc/prod_bloc.dart';
import 'package:sweet_shop_c/features/product/presentation/cubit/prod_cubit.dart';
import 'package:sweet_shop_c/features/product/presentation/rate/rate_cubit.dart';
import 'package:sweet_shop_c/features/profile/cubit/profile%20cubit/profile_cubit.dart';
import 'package:sweet_shop_c/features/signin/cubit/signin%20cubit/signin_cubit.dart';
import 'package:sweet_shop_c/features/signin/pages/signin_page.dart';
import 'package:sweet_shop_c/features/signup/cubit/signup%20cubit/signup_cubit.dart';
import 'package:sweet_shop_c/get_it.dart' as get_it;
import 'package:sweet_shop_c/splash_page.dart';

final emailRegExp = RegExp(r'^[a-zA-Z0-9._%+-]+@gmail\.com$');
late Size mediaQuery;
final FlutterLocalization localization = FlutterLocalization.instance;
late SharedPreferences sharedPreferences;
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper.database;
  await get_it.init();
  sharedPreferences = await SharedPreferences.getInstance();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    localization.init(
      mapLocales: [
        MapLocale(
          'en',
          AppLocale.en,
          countryCode: 'US',
        ),
        MapLocale(
          'ar',
          AppLocale.ar,
          countryCode: 'DZ',
        ),
      ],
      initLanguageCode: 'ar',
    );
    localization.onTranslatedLanguage = _onTranslatedLanguage;
  }

  void _onTranslatedLanguage(Locale? locale) {
    setState(() {});
  }

  bool isCon = false;

  Future<void> isConnected() async {
    Networkinfo networkinfo =
        NetworkinfoImpl(netCheck: InternetConnectionChecker.createInstance());
    if (await networkinfo.isConnected == true) {
      isCon = true;
    } else {
      isCon = false;
    }
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    isConnected();

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ThemeBloc()..add(GetCurrentThemeEvent()),
        ),
        BlocProvider(create: (context) => SignupCubit(DioConsumer(dio: Dio()))),
        BlocProvider(create: (context) => SigninCubit(DioConsumer(dio: Dio()))),
        BlocProvider(
            create: (context) => ProfileCubit(DioConsumer(dio: Dio()))),
        BlocProvider(create: (context) => NavCubit()),
        BlocProvider(
            create: (context) => CategBloc(getAllCategUC: get_it.sl())),
        BlocProvider(
            create: (context) => ProdBloc(
                getAllProUC: get_it.sl(), getProdDetailsUC: get_it.sl())),
        BlocProvider(
            create: (context) => TopProdBloc(getTopProductsUC: get_it.sl())),
        BlocProvider(create: (context) => CartCubit()),
        BlocProvider(create: (context) => SizeProdCubit()),
        BlocProvider(create: (context) => SearchCubit(DioConsumer(dio: Dio()))),
        BlocProvider(
            create: (context) => OrderBloc(getAllOrdersUC: get_it.sl())),
        BlocProvider(create: (context) => OrderCubit(DioConsumer(dio: Dio()))),
        BlocProvider(
            create: (context) => RateCubit(api: DioConsumer(dio: Dio()))),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(builder: (context, state) {
        if (state is LoadedThemeState) {
          return MaterialApp(
              navigatorKey: navigatorKey,
              supportedLocales: localization.supportedLocales,
              localizationsDelegates: localization.localizationsDelegates,
              debugShowCheckedModeBanner: false,
              theme: state.themeData,
              home: sharedPreferences.getString("currentUser") == null
                  ? const SplashPage()
                  : const HomePage());
        } else {
          return const SizedBox.shrink();
        }
      }),
    );
  }
}
