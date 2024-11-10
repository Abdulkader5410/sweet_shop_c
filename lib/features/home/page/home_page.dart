import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/app_theme/theme%20bloc/theme_bloc.dart';
import 'package:sweet_shop_c/core/app_theme/theme%20bloc/theme_event.dart';
import 'package:sweet_shop_c/core/database/db.dart';
import 'package:sweet_shop_c/features/cart/pages/cart_page.dart';
import 'package:sweet_shop_c/features/category/presentation/bloc/categ%20bloc/categ_bloc.dart';
import 'package:sweet_shop_c/features/category/presentation/ui/screens/category_screen.dart';
import 'package:sweet_shop_c/features/home/cubit/nav%20cubit/nav_cubit.dart';
import 'package:sweet_shop_c/features/profile/pages/profile_page.dart';
import 'package:sweet_shop_c/features/signup/pages/signup_page.dart';
import 'package:sweet_shop_c/main.dart';
import 'package:sweet_shop_c/splash_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavCubit, int>(
      builder: (context, index) {
        return Scaffold(
          drawer: Drawer(
            backgroundColor: Colors.red,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                    onTap: () {
                      localization.translate('en');
                    },
                    child: const Text('En')),
                InkWell(
                    onTap: () {
                      localization.translate('ar');
                    },
                    child: const Text('Ar')),
                InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return Center(
                              child: Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                      color: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? darkColor
                                          : lightColor,
                                      borderRadius: BorderRadius.circular(20)),
                                  width: 100,
                                  height: 100,
                                  child: const CircularProgressIndicator(
                                    color: primaryColor,
                                  )));
                        },
                      );

                      if (Theme.of(context).brightness == Brightness.dark) {
                        context.read<ThemeBloc>().add(
                            ChangeThemeEvent(myThemes: MyThemes.values[0]));
                      } else if (Theme.of(context).brightness ==
                          Brightness.light) {
                        context.read<ThemeBloc>().add(
                            ChangeThemeEvent(myThemes: MyThemes.values[1]));
                      }
                      Future.delayed(
                        const Duration(seconds: 2),
                        () {
                          Navigator.pop(context);
                        },
                      );
                    },
                    child: const Icon(Icons.light_mode_outlined))
              ],
            ),
          ),
          body: _getPage(index, context),
          bottomNavigationBar: BottomNavigationBar(
              selectedLabelStyle: Theme.of(context).textTheme.displayMedium,
              unselectedLabelStyle: Theme.of(context).textTheme.displayMedium,
              selectedItemColor: primaryColor,
              backgroundColor: Theme.of(context).brightness == Brightness.light
                  ? lightColor
                  : darkColor,
              currentIndex: index,
              unselectedItemColor: greyColor,
              onTap: (val) {
                context.read<NavCubit>().changePage(val);
              },
              items: [
                BottomNavigationBarItem(
                  label: localization.currentLocale!.languageCode == "ar"
                      ? AppLocale.ar['home']
                      : AppLocale.en['home'],
                  icon: const Icon(
                    Icons.store_outlined,
                  ),
                ),
                BottomNavigationBarItem(
                    label: localization.currentLocale!.languageCode == "ar"
                        ? AppLocale.ar['profile']
                        : AppLocale.en['profile'],
                    icon: const Icon(
                      Icons.person_2_outlined,
                    )),
                BottomNavigationBarItem(
                    label: localization.currentLocale!.languageCode == "ar"
                        ? AppLocale.ar['cart']
                        : AppLocale.en['cart'],
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                    )),
                BottomNavigationBarItem(
                    label: localization.currentLocale!.languageCode == "ar"
                        ? AppLocale.ar['order']
                        : AppLocale.en['order'],
                    icon: const Icon(
                      Icons.access_time_outlined,
                    )),
              ]),
        );
      },
    );
  }

  Widget _getPage(int index, BuildContext context) {
    switch (index) {
      case 0:
        return const CategoryPage();
      case 1:
        return const ProfilePage();
      case 2:
        return const CartPage();
      case 3:
        return const SignupPage();
      default:
        return const HomePage();
    }
  }
}
