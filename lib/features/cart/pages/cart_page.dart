import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/features/cart/cart%20cubit/cart_cubit.dart';
import 'package:sweet_shop_c/features/cart/widgets/cart_widget.dart';
import 'package:sweet_shop_c/features/order/presentation/ui/screens/main_order_page.dart';
import 'package:sweet_shop_c/main.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartPage> {
  @override
  void initState() {
    super.initState();
  }

  Future getData() async {
    context.read<CartCubit>().getTotalPrices();
    context.read<CartCubit>().getTotalQun();
  }

  @override
  Widget build(BuildContext context) {
    mediaQuery = MediaQuery.sizeOf(context);
    context.read<CartCubit>().getCartInfo();

    return BlocConsumer<CartCubit, CartState>(
      listener: (context, state) {},
      builder: (context, state) {
        if (state is CartLoading) {
          return const Center(
              child: CircularProgressIndicator(
            strokeWidth: 1,
          ));
        } else if (state is CartLoaded) {
          print("STATE CART IS >>>>>>>>>>>>>>>>>>> : ${state.cart}");

          if (state.cart == null) {
            return Center(
              child: Text(
                "السلة فارغة",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            );
          }

          return FutureBuilder(
              future: getData(),
              builder: (context, snapshot) {
                return Scaffold(
                    appBar: AppBar(
                      title: Text(
                        AppLocale.get(AppLocale.cart),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      actions: [
                        IconButton(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return Dialog(
                                    child: Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                          color: Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? darkPrimaryColor
                                              : lightColor.withOpacity(0.5),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(12))),
                                      width: 100,
                                      height: 140,
                                      child: Column(
                                        children: [
                                          Center(
                                              child: Text(
                                            AppLocale.get(AppLocale.infoCart),
                                            textAlign: TextAlign.center,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displayLarge,
                                          )),
                                          const SizedBox(height: 20),
                                          MaterialButton(
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12)),
                                            color: primaryColor,
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            child: Text(
                                              AppLocale.get(AppLocale.ok),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayLarge!
                                                  .copyWith(
                                                      color: Theme.of(context)
                                                                  .brightness ==
                                                              Brightness.dark
                                                          ? darkPrimaryColor
                                                          : lightColor),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            icon: const Icon(Icons.info_outline))
                      ],
                    ),
                    body: Column(children: [
                      Expanded(
                        child: ListView.builder(
                          itemCount:
                              state.cart != null ? state.cart!.length : 0,
                          itemBuilder: (context, index) {
                            return Dismissible(
                              key: Key("$index"),
                              background: Container(
                                padding: const EdgeInsets.only(left: 20),
                                alignment: Alignment.centerLeft,
                                color: Colors.red,
                                child: const Icon(
                                  Icons.delete,
                                  color: Colors.white,
                                ),
                              ),
                              movementDuration: const Duration(seconds: 1),
                              onDismissed: (direction) {
                                if (direction == DismissDirection.startToEnd) {
                                  context.read<CartCubit>().deleteCart(
                                      idPro: state.cart![index]['id_pro'],
                                      newCart: state.cart!);
                                }
                                if (direction == DismissDirection.endToStart) {
                                  context.read<CartCubit>().deleteCart(
                                      idPro: state.cart![index]['id_pro'],
                                      newCart: state.cart!);
                                }
                              },
                              child: state.cart == null
                                  ? const SizedBox()
                                  : CartWidget(
                                      cart: state.cart![index],
                                      listCart: state.cart!,
                                      index: index,
                                    ),
                            );
                          },
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        decoration: BoxDecoration(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? darkPrimaryColor
                              : lightPrimaryColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        height: mediaQuery.height / 4.6,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Text(
                                "${AppLocale.get(AppLocale.cartTotalPrice)} ${context.read<CartCubit>().totalPrices}",
                                style:
                                    Theme.of(context).textTheme.displayMedium,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Text(
                                "${AppLocale.get(AppLocale.cartTotalQutityn)} ${context.read<CartCubit>().totalQun}",
                                style:
                                    Theme.of(context).textTheme.displayMedium,
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              width: mediaQuery.width,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => MainOrderPage(
                                            cart: state.cart!,
                                            totalPrices: context
                                                .read<CartCubit>()
                                                .totalPrices),
                                      ));

                                  context.read<CartCubit>().deleteAllCartUser();
                                },
                                child: Text(
                                  "${AppLocale.get(AppLocale.placeOrder)} ",
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium!
                                      .copyWith(
                                          color: Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? darkPrimaryColor
                                              : lightColor),
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                    ]));
              });
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
