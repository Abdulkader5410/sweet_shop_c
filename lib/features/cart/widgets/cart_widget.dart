import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_c/core/api/endpoints.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/features/cart/cart%20cubit/cart_cubit.dart';

class CartWidget extends StatefulWidget {
  final Map<String, dynamic> cart;
  final List<Map<String, dynamic>> listCart;
  final int index;

  const CartWidget({
    super.key,
    required this.cart,
    required this.index,
    required this.listCart,
  });

  @override
  State<CartWidget> createState() => _CartWidgetState();
}

class _CartWidgetState extends State<CartWidget> {
  // String displayImage() {
  //   String originalImage = widget.cart['image'];
  //   return originalImage.replaceAll("localhost", EndPoints.deviceIp);
  // }

  @override
  Widget build(BuildContext context) {
    log("widget.cart['image']  ${widget.cart['image']}");
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? darkPrimaryColor
              : lightPrimaryColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: Colors.transparent,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: Image.network(
                    widget.cart['image'],
                    fit: BoxFit.cover,
                    width: 100,
                    height: 100,
                  ),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.cart['name'],
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Text(
                      "${widget.cart['size']}   |",
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Text(
                      "${widget.cart['price']}\$",
                      style: Theme.of(context)
                          .textTheme
                          .displayMedium!
                          .copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(
              width: 20,
            ),
            Container(
              width: 30,
              height: 90,
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark
                    ? darkPrimaryColor
                    : lightColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                      onTap: () {
                        // setState(() {
                        //   widget.qun = widget.qun + 1;
                        //   Map<String, dynamic> c = {
                        //     'id_cart': widget.cart['id_cart'],
                        //     'id_pro': widget.cart['id_pro'],
                        //     'qun': widget.qun,
                        //   };
                        //   DatabaseHelper.updateCart(c);
                        //   DatabaseHelper.getCart()
                        //       .then((value) => print(value));
                        // });

                        Map<String, dynamic> oldCart = widget.cart;
                        int qun = oldCart['qun'];

                        print("NEW CART : $oldCart");

                        qun = qun + 1;

                        print("AFTER CART : $oldCart");

                        Map<String, dynamic> c = {
                          'id_cart': oldCart['id_cart'],
                          'id_pro': oldCart['id_pro'],
                          'qun': qun,
                        };

                        print("NEW CART : $c");

                        context.read<CartCubit>().modifedQunItem(c);
                        context.read<CartCubit>().getTotalPrices();
                        context.read<CartCubit>().getTotalQun();
                      },
                      child: const Icon(
                        Icons.add_circle,
                        size: 25,
                      )),
                  BlocBuilder<CartCubit, CartState>(
                    builder: (context, state) {
                      if (state is CartLoaded) {
                        return Text(
                          "${state.cart![widget.index]['qun']}",
                          style: Theme.of(context).textTheme.titleSmall,
                        );
                      } else {
                        return Text(
                          "1",
                          style: Theme.of(context).textTheme.titleSmall,
                        );
                      }
                    },
                  ),
                  GestureDetector(
                      onTap: () {
                        Map<String, dynamic> oldCart = widget.cart;
                        int qun = oldCart['qun'];

                        print("NEW CART : $oldCart");
                        if (qun > 1) {
                          qun = qun - 1;

                          print("AFTER CART : $oldCart");

                          Map<String, dynamic> c = {
                            'id_cart': oldCart['id_cart'],
                            'id_pro': oldCart['id_pro'],
                            'qun': qun,
                          };

                          print("NEW CART : $c");

                          context.read<CartCubit>().modifedQunItem(c);
                        }
                      },
                      child: const Icon(
                        Icons.remove_circle,
                        size: 25,
                      )),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
