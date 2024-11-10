import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:sweet_shop_c/core/api/dio_consumer.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/app_theme/theme%20bloc/theme_bloc.dart';
import 'package:sweet_shop_c/core/app_theme/theme%20bloc/theme_event.dart';
import 'package:sweet_shop_c/core/app_theme/theme%20bloc/theme_state.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/app_language/lang_cubit.dart';
import 'package:sweet_shop_c/core/database/db.dart';
import 'package:sweet_shop_c/features/cart/cart%20cubit/cart_cubit.dart';
import 'package:sweet_shop_c/features/cart/pages/cart_page.dart';
import 'package:sweet_shop_c/features/category/presentation/bloc/categ%20bloc/categ_bloc.dart';
import 'package:sweet_shop_c/features/category/presentation/bloc/top%20prod%20bloc/top_prod_bloc.dart';
import 'package:sweet_shop_c/features/home/cubit/nav%20cubit/nav_cubit.dart';
import 'package:sweet_shop_c/features/home/page/home_page.dart';
import 'package:sweet_shop_c/features/product/presentation/bloc/prod%20bloc/prod_bloc.dart';
import 'package:sweet_shop_c/features/profile/cubit/profile%20cubit/profile_cubit.dart';
import 'package:sweet_shop_c/features/signin/cubit/signin%20cubit/signin_cubit.dart';
import 'package:sweet_shop_c/features/signin/pages/signin_page.dart';
import 'package:sweet_shop_c/features/signup/cubit/signup%20cubit/signup_cubit.dart';
import 'package:sweet_shop_c/get_it.dart' as getIt;
import 'package:sweet_shop_c/splash_page.dart';

final emailRegExp = RegExp(r'^[a-zA-Z0-9._%+-]+@gmail\.com$');
late Size mediaQuery;
final FlutterLocalization localization = FlutterLocalization.instance;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper.database;
  await getIt.init();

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
        const MapLocale(
          'en',
          AppLocale.en,
          countryCode: 'US',
        ),
        const MapLocale(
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

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    print(
        " localization.currentLocale!.languageCode  ${localization.currentLocale!.languageCode}");
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => LanguageCubit(),
        ),
        BlocProvider(
          create: (context) => ThemeBloc()..add(GetCurrentThemeEvent()),
        ),
        BlocProvider(create: (context) => SignupCubit(DioConsumer(dio: Dio()))),
        BlocProvider(create: (context) => SigninCubit(DioConsumer(dio: Dio()))),
        BlocProvider(
            create: (context) => ProfileCubit(DioConsumer(dio: Dio()))),
        BlocProvider(create: (context) => NavCubit()),
        BlocProvider(create: (context) => CategBloc(getAllCategUC: getIt.sl())),
        BlocProvider(
            create: (context) => ProdBloc(
                getAllProUC: getIt.sl(), getProdDetailsUC: getIt.sl())),
        BlocProvider(
            create: (context) => TopProdBloc(getTopProductsUC: getIt.sl())),
        BlocProvider(create: (context) => CartCubit()),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(builder: (context, state) {
        if (state is LoadedThemeState) {
          return MaterialApp(
              supportedLocales: localization.supportedLocales,
              localizationsDelegates: localization.localizationsDelegates,
              // localeResolutionCallback: (locale, supportedLocales) {
              //   if (locale != null && locale.languageCode == 'ar') {
              //     return const Locale('ar');
              //   }
              //   return const Locale('en');
              // },
              debugShowCheckedModeBanner: false,
              theme: state.themeData,
              home: const CartPage());
        } else {
          return const SizedBox.shrink();
        }
      }),
    );
  }
}
