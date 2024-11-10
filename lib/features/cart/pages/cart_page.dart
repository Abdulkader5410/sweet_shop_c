import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_c/features/cart/cart%20cubit/cart_cubit.dart';
import 'package:sweet_shop_c/features/cart/widgets/cart_widget.dart';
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
          print("STATE CART IS : ${state.cart}");

          return Scaffold(
              appBar: AppBar(
                title: Text(
                  "Cart",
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
                                decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(25))),
                                width: 100,
                                height: 120,
                                child: Column(
                                  children: [
                                    const Center(
                                        child: Text(
                                            "Move item to right to delete it")),
                                    const SizedBox(height: 20),
                                    MaterialButton(
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(25)),
                                      color: Colors.black,
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: const Text(
                                        "Ok",
                                        style: TextStyle(color: Colors.white),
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
                    itemCount: state.cart != null ? state.cart!.length : 0,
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
                          // if (direction == DismissDirection.startToEnd) {
                          //   context.read<CartCubit>().deleteCart(
                          //       cart[index]['id_cart'],
                          //       products[index]['id_pro']);
                          // }
                        },
                        child:
                            //  Center(
                            //   child: Container(
                            //     margin: const EdgeInsets.symmetric(
                            //         vertical: 10, horizontal: 10),
                            //     padding: const EdgeInsets.all(8),
                            //     decoration: BoxDecoration(
                            //       color: lightColor,
                            //       borderRadius: BorderRadius.circular(25),
                            //     ),
                            //     child: Row(
                            //       mainAxisAlignment: MainAxisAlignment.center,
                            //       children: [
                            //         Container(
                            //           width: 70,
                            //           height: 70,
                            //           decoration: const BoxDecoration(
                            //               color: Colors.transparent,
                            //               image: DecorationImage(
                            //                   image: AssetImage(
                            //                       'assets/images/profile_photo.jpg'))),
                            //         ),
                            //         const SizedBox(
                            //           width: 20,
                            //         ),
                            //         const Column(
                            //           crossAxisAlignment: CrossAxisAlignment.start,
                            //           children: [
                            //             SizedBox(
                            //               width: 200,
                            //               child: Text(
                            //                 "title",
                            //                 maxLines: 2,
                            //                 overflow: TextOverflow.ellipsis,
                            //               ),
                            //             ),
                            //             SizedBox(
                            //               height: 10,
                            //             ),
                            //             Text(
                            //               "price",
                            //               style:
                            //                   TextStyle(fontWeight: FontWeight.w700),
                            //             ),
                            //           ],
                            //         ),
                            //         Container(
                            //           width: 30,
                            //           height: 90,
                            //           decoration: BoxDecoration(
                            //             color: lightColor,
                            //             borderRadius: BorderRadius.circular(15),
                            //           ),
                            //           child: Column(
                            //             mainAxisAlignment:
                            //                 MainAxisAlignment.spaceBetween,
                            //             children: [
                            //               GestureDetector(
                            //                   onTap: () {
                            //                     // int q = cart[index]['qun'];
                            //                     // setState(() {
                            //                     //   q = q + 1;
                            //                     //   Map<String, dynamic> c = {
                            //                     //     'id_cart': cart[index]
                            //                     //         ['id_cart'],
                            //                     //     'id_pro': cart[index]
                            //                     //         ['id_pro'],
                            //                     //     'qun': q,
                            //                     //   };
                            //                     //   DatabaseHelper.updateCart(c);
                            //                     //   DatabaseHelper.getCart().then(
                            //                     //       (value) => print(value));
                            //                     // });
                            //                   },
                            //                   child: const Icon(Icons.add_circle)),
                            //               const Text("qun"),
                            //               GestureDetector(
                            //                   onTap: () {
                            //                     if (state is CartLoaded) {
                            //                       state.cart![index]['name'];
                            //                     }
                            //                     // int q = cart[index]['qun'];

                            //                     // setState(() {
                            //                     //   if (q != 1) {
                            //                     //     q = q - 1;

                            //                     //     Map<String, dynamic> c = {
                            //                     //       'id_cart': cart[index]
                            //                     //           ['id_cart'],
                            //                     //       'id_pro': cart[index]
                            //                     //           ['id_pro'],
                            //                     //       'qun': q,
                            //                     //     };
                            //                     //     DatabaseHelper.updateCart(c);
                            //                     //     DatabaseHelper.getCart().then(
                            //                     //         (value) => print(value));
                            //                     //   }
                            //                     // });
                            //                   },
                            //                   child: const Icon(Icons.remove_circle)),
                            //             ],
                            //           ),
                            //         )
                            //       ],
                            //     ),
                            //   ),
                            // ),

                            state.cart == null
                                ? SizedBox()
                                : CartWidget(
                                    cart: state.cart![index],
                                  ),
                      );
                    },
                  ),
                ),
                Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  height: mediaQuery.height / 3.75,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(left: 20),
                        child: Text(
                          "Total Price : 200\$",
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.only(left: 20),
                        child: Text(
                          "Total Quntity :10",
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      Container(
                        height: 50,
                        width: mediaQuery.width,
                        margin: const EdgeInsets.symmetric(horizontal: 15),
                        decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(25)),
                        child: MaterialButton(
                          onPressed: () {
                            showModalBottomSheet(
                              showDragHandle: true,
                              isScrollControlled: true,
                              useRootNavigator: true,
                              isDismissible: true,
                              context: context,
                              builder: (context) {
                                return Container(
                                  padding: const EdgeInsets.all(16),
                                  height: 350,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      const SizedBox(
                                        height: 25,
                                      ),
                                      TextFormField(
                                        onChanged: (value) {},
                                        decoration: InputDecoration(
                                            focusedBorder: OutlineInputBorder(
                                                borderSide: const BorderSide(
                                                    color: Colors.black),
                                                borderRadius:
                                                    BorderRadius.circular(25)),
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(25)),
                                            hintText:
                                                "Enter your phone number"),
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                      TextFormField(
                                        decoration: InputDecoration(
                                            focusedBorder: OutlineInputBorder(
                                                borderSide: const BorderSide(
                                                    color: Colors.black),
                                                borderRadius:
                                                    BorderRadius.circular(25)),
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(25)),
                                            hintText: "Enter your address"),
                                      ),
                                      const SizedBox(
                                        height: 25,
                                      ),
                                      Container(
                                        height: 50,
                                        width: mediaQuery.width,
                                        decoration: BoxDecoration(
                                            color: Colors.black,
                                            borderRadius:
                                                BorderRadius.circular(25)),
                                        child: MaterialButton(
                                          onPressed: () {
                                            // context.read<OrderCubit>().addToOrder(
                                            //       OrderModel(
                                            //           address: context
                                            //               .read<OrderCubit>()
                                            //               .addressController
                                            //               .text,
                                            //           dateOrder: DateTime.now()
                                            //               .toString(),
                                            //           price: totalPrices,
                                            //           phone: context
                                            //               .read<OrderCubit>()
                                            //               .phoneController
                                            //               .text,
                                            //           status: "Pending"),
                                            //     );
                                          },
                                          child: const Text(
                                            "Place Order",
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: const Text(
                            "Checkout",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ]));
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
