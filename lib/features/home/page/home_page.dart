import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/app_theme/theme%20bloc/theme_bloc.dart';
import 'package:sweet_shop_c/core/app_theme/theme%20bloc/theme_event.dart';
import 'package:sweet_shop_c/core/utilities/snakBar.dart';
import 'package:sweet_shop_c/features/cart/pages/cart_page.dart';
import 'package:sweet_shop_c/features/category/presentation/ui/screens/category_screen.dart';
import 'package:sweet_shop_c/features/home/cubit/nav%20cubit/nav_cubit.dart';
import 'package:sweet_shop_c/features/order/presentation/ui/screens/all_orders_page.dart';
import 'package:sweet_shop_c/features/profile/pages/profile_page.dart';
import 'package:sweet_shop_c/features/signin/pages/signin_page.dart';
import 'package:sweet_shop_c/main.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late bool isEn = false;
  late bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavCubit, int>(
      builder: (context, index) {
        return Directionality(
          textDirection: localization.currentLocale!.languageCode == 'ar'
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: Scaffold(
            drawer: Drawer(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  const SizedBox(
                    height: 100,
                  ),
                  InkWell(
                      onTap: () {
                        localization.translate('en');
                        showDialog(
                          context: context,
                          builder: (context) {
                            return Center(
                                child: Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                        color: Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? darkPrimaryColor
                                            : lightColor,
                                        borderRadius:
                                            BorderRadius.circular(20)),
                                    width: 100,
                                    height: 100,
                                    child: const CircularProgressIndicator(
                                      color: primaryColor,
                                    )));
                          },
                        );
                        setState(() {
                          isEn = true;
                        });

                        print(
                            "localization.currentLocale >>>>>> ${localization.currentLocale!.languageCode}");

                        Future.delayed(
                          const Duration(seconds: 2),
                          () {
                            Navigator.pop(context);
                            Navigator.pop(context);
                          },
                        );
                      },
                      child: Container(
                        width: 90,
                        height: 45,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color: isEn &&
                                        Theme.of(context)
                                                .drawerTheme
                                                .backgroundColor ==
                                            darkPrimaryColor
                                    ? lightColor
                                    : isEn &&
                                            Theme.of(context)
                                                    .drawerTheme
                                                    .backgroundColor ==
                                                lightColor
                                        ? darkPrimaryColor
                                        : !isEn &&
                                                Theme.of(context)
                                                        .drawerTheme
                                                        .backgroundColor ==
                                                    lightColor
                                            ? lightColor
                                            : darkPrimaryColor),
                            borderRadius: BorderRadius.circular(20),
                            color:
                                Theme.of(context).drawerTheme.backgroundColor ==
                                        darkPrimaryColor
                                    ? darkPrimaryColor
                                    : lightColor),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'EN',
                              style: Theme.of(context).textTheme.displayMedium,
                            ),
                          ],
                        ),
                      )),
                  const SizedBox(
                    height: 10,
                  ),
                  InkWell(
                      onTap: () {
                        localization.translate('ar');

                        showDialog(
                          context: context,
                          builder: (context) {
                            return Center(
                                child: Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                        color: Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? darkPrimaryColor
                                            : lightColor,
                                        borderRadius:
                                            BorderRadius.circular(20)),
                                    width: 100,
                                    height: 100,
                                    child: const CircularProgressIndicator(
                                      color: primaryColor,
                                    )));
                          },
                        );

                        setState(() {
                          isEn = false;
                        });

                        print(
                            "localization.currentLocale >>>>>> ${localization.currentLocale!.languageCode}");

                        Future.delayed(
                          const Duration(seconds: 2),
                          () {
                            Navigator.pop(context);
                            Navigator.pop(context);
                          },
                        );
                      },
                      child: Container(
                        width: 90,
                        height: 45,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color: isEn &&
                                        Theme.of(context)
                                                .drawerTheme
                                                .backgroundColor ==
                                            darkPrimaryColor
                                    ? darkPrimaryColor
                                    : isEn &&
                                            Theme.of(context)
                                                    .drawerTheme
                                                    .backgroundColor ==
                                                lightColor
                                        ? lightColor
                                        : !isEn &&
                                                Theme.of(context)
                                                        .drawerTheme
                                                        .backgroundColor ==
                                                    lightColor
                                            ? darkPrimaryColor
                                            : lightColor),
                            borderRadius: BorderRadius.circular(20),
                            color:
                                Theme.of(context).drawerTheme.backgroundColor ==
                                        darkPrimaryColor
                                    ? darkPrimaryColor
                                    : lightColor),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'AR',
                              style: Theme.of(context).textTheme.displayMedium,
                            ),
                          ],
                        ),
                      )),
                  const SizedBox(
                    height: 10,
                  ),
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
                                            ? darkPrimaryColor
                                            : lightColor,
                                        borderRadius:
                                            BorderRadius.circular(20)),
                                    width: 100,
                                    height: 100,
                                    child: const CircularProgressIndicator(
                                      color: primaryColor,
                                    )));
                          },
                        );

                        if (Theme.of(context).drawerTheme.backgroundColor ==
                            darkPrimaryColor) {
                          print("ISDARK");
                          context.read<ThemeBloc>().add(
                              ChangeThemeEvent(myThemes: MyThemes.values[0]));
                          setState(() {
                            isDark = true;
                          });
                        } else if (Theme.of(context)
                                .drawerTheme
                                .backgroundColor ==
                            lightColor) {
                          print("ISLIGHT");
                          context.read<ThemeBloc>().add(
                              ChangeThemeEvent(myThemes: MyThemes.values[1]));
                          setState(() {
                            isDark = false;
                          });
                        }

                        Future.delayed(
                          const Duration(seconds: 2),
                          () {
                            Navigator.pop(context);
                          },
                        );
                      },
                      child: Container(
                        width: 90,
                        height: 45,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color:
                                Theme.of(context).drawerTheme.backgroundColor ==
                                        darkPrimaryColor
                                    ? darkPrimaryColor
                                    : lightColor),
                        child: Icon(
                          isDark
                              ? Icons.light_mode_outlined
                              : Icons.nightlight_outlined,
                          color: greyColor,
                        ),
                      )),
                  const SizedBox(
                    height: 10,
                  ),
                  InkWell(
                      onTap: () {},
                      child: Container(
                        width: 90,
                        height: 45,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color:
                                Theme.of(context).drawerTheme.backgroundColor ==
                                        darkPrimaryColor
                                    ? darkPrimaryColor
                                    : lightColor),
                        child: const Icon(
                          Icons.info_outline,
                          color: greyColor,
                        ),
                      )),
                  const SizedBox(
                    height: 50,
                  ),
                  InkWell(
                    onTap: () async {
                      dynamic res = await Dio().get(
                          "https://sweet-shop-main.vercel.app/api/v1.0.0/users/logout");
                      if (res.toString().contains("success")) {
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => SigninPage()));
                      } else {
                        ShowSnakBar().ErrorSnakBar(
                            context: context, message: "حدث خطأ في الإنترنت");
                      }
                    },
                    child: Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.red[700]),
                        child: Text(
                          "تسجيل الخروج",
                          style: Theme.of(context).textTheme.displayMedium,
                        )),
                  )
                ],
              ),
            ),
            body: _getPage(index, context),
            bottomNavigationBar: BottomNavigationBar(
                selectedLabelStyle: Theme.of(context).textTheme.displayMedium,
                unselectedLabelStyle: Theme.of(context).textTheme.displayMedium,
                selectedItemColor: primaryColor,
                backgroundColor:
                    Theme.of(context).brightness == Brightness.light
                        ? lightColor
                        : darkPrimaryColor,
                currentIndex: index,
                unselectedItemColor: greyColor,
                onTap: (val) {
                  context.read<NavCubit>().changePage(val);
                },
                items: [
                  BottomNavigationBarItem(
                    label: AppLocale.get(AppLocale.home),
                    icon: const Icon(
                      Icons.store_outlined,
                    ),
                  ),
                  BottomNavigationBarItem(
                      label: AppLocale.get(AppLocale.profile),
                      icon: const Icon(
                        Icons.person_2_outlined,
                      )),
                  BottomNavigationBarItem(
                      label: AppLocale.get(AppLocale.cart),
                      icon: const Icon(
                        Icons.shopping_cart_outlined,
                      )),
                  BottomNavigationBarItem(
                      label: AppLocale.get(AppLocale.orders),
                      icon: const Icon(
                        Icons.access_time_outlined,
                      )),
                ]),
          ),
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
        return AllOrdersPage();
      default:
        return const HomePage();
    }
  }
}
