import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/utilities/snakBar.dart';
import 'package:sweet_shop_c/features/order/presentation/bloc/ordercubit/order_cubit.dart';
import 'package:sweet_shop_c/features/order/presentation/ui/screens/all_orders_page.dart';
import 'package:sweet_shop_c/features/order/presentation/ui/screens/order_details_page.dart';
import 'package:sweet_shop_c/features/order/presentation/ui/screens/pay_page.dart';
import 'package:sweet_shop_c/main.dart';

class FinishOrderPage extends StatefulWidget {
  final bool del;
  final LatLng? point;
  final List<Map<String, dynamic>>? cart;
  final String? payWay;
  final double totalPrices, dis, time;
  const FinishOrderPage({
    super.key,
    required this.cart,
    required this.payWay,
    required this.totalPrices,
    required this.dis,
    required this.time,
    required this.point,
    required this.del,
  });

  @override
  State<FinishOrderPage> createState() => _FinishOrderPageState();
}

class _FinishOrderPageState extends State<FinishOrderPage> {
  late double cartPrice = 0;
  late bool isDark;

  dynamic showSyriatelPay() {
    TextEditingController con1 = TextEditingController();
    TextEditingController con2 = TextEditingController();
    TextEditingController con3 = TextEditingController();

    return showModalBottomSheet(
      showDragHandle: true,
      isScrollControlled: true,
      useRootNavigator: true,
      isDismissible: true,
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: localization.currentLocale!.languageCode == 'ar'
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: Padding(
            padding: MediaQuery.of(context).viewInsets,
            child: Container(
              color: lightColor,
              padding: const EdgeInsets.all(16),
              height: 400,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(12))),
                    height: 50,
                    width: mediaQuery.width,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: const BoxDecoration(
                        border: Border.symmetric(
                            vertical: BorderSide(color: Colors.red, width: 2))),
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 25,
                        ),
                        Container(
                          padding: const EdgeInsets.all(1),
                          color: Colors.red,
                          child: TextFormField(
                            controller: con1,
                            onChanged: (value) {},
                            style: Theme.of(context).textTheme.displayLarge,
                            decoration: InputDecoration(
                                hintText: AppLocale.get(AppLocale.accountPay)),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          padding: const EdgeInsets.all(1),
                          color: Colors.red,
                          child: TextFormField(
                            controller: con2,
                            style: Theme.of(context).textTheme.displayLarge,
                            onChanged: (value) {},
                            decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                        color: darkPrimaryColor),
                                    borderRadius: BorderRadius.circular(12)),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                hintText: AppLocale.get(AppLocale.name)),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        TextFormField(
                          controller: con3,
                          style: Theme.of(context).textTheme.displayLarge,
                          decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(
                                  borderSide:
                                      const BorderSide(color: darkPrimaryColor),
                                  borderRadius: BorderRadius.circular(12)),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              hintText: AppLocale.get(AppLocale.password)),
                        ),
                        const SizedBox(
                          height: 25,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 50,
                    width: mediaQuery.width,
                    decoration: const BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(12),
                            bottomRight: Radius.circular(12))),
                    child: MaterialButton(
                      onPressed: () {
                        if (con1.text.isEmpty ||
                            con2.text.isEmpty ||
                            con3.text.isEmpty) {
                          Navigator.pop(context);
                          ShowSnakBar().ErrorSnakBar(
                              context: context,
                              message: AppLocale.get(AppLocale.checkOnFields));
                        } else {
                          // // Navigator.pop(context);
                          // // ShowSnakBar().PayedSnakbar(
                          // //   context: context,
                          // //   message: AppLocale.get(AppLocale.successPay),
                          // //   onPress: () {
                          // //     if (!mounted) return;
                          // //     setState(() {
                          // //       Future.delayed(Duration(seconds: 1));
                          // //       Navigator.pop(context);
                          // //       Navigator.pushReplacement(
                          // //         context,
                          // //         MaterialPageRoute(
                          // //           builder: (context) => OrderDetailesPage(),
                          // //         ),
                          // //       );
                          // //     });
                          // //   },
                          // );

                          // Future.delayed(
                          //   Duration(seconds: 2),
                          //   () {
                          //     Navigator.pushReplacement(
                          //         context,
                          //         MaterialPageRoute(
                          //           builder: (context) => OrderDetailesPage(),
                          //         ));
                          //   },
                          // );
                        }
                      },
                      child: Text(
                        AppLocale.get(AppLocale.confirmPay),
                        style: const TextStyle(color: lightColor),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  dynamic showMtnPay() {
    return showModalBottomSheet(
      backgroundColor: lightColor,
      showDragHandle: true,
      isScrollControlled: true,
      useRootNavigator: true,
      isDismissible: true,
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: localization.currentLocale!.languageCode == 'ar'
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: Padding(
            padding: MediaQuery.of(context).viewInsets,
            child: Container(
              padding: const EdgeInsets.all(16),
              height: 400,
              color: lightColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                        color: Colors.yellow,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(12))),
                    height: 50,
                    width: mediaQuery.width,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: const BoxDecoration(
                        border: Border.symmetric(
                            vertical:
                                BorderSide(color: Colors.yellow, width: 2))),
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 25,
                        ),
                        TextFormField(
                          onChanged: (value) {},
                          style: Theme.of(context).textTheme.displayLarge,
                          decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(
                                  borderSide:
                                      const BorderSide(color: darkPrimaryColor),
                                  borderRadius: BorderRadius.circular(12)),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              hintText: AppLocale.get(AppLocale.accountPay)),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        TextFormField(
                          style: Theme.of(context).textTheme.displayLarge,
                          onChanged: (value) {},
                          decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(
                                  borderSide:
                                      const BorderSide(color: darkPrimaryColor),
                                  borderRadius: BorderRadius.circular(12)),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              hintText: AppLocale.get(AppLocale.name)),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        TextFormField(
                          style: Theme.of(context).textTheme.displayLarge,
                          decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(
                                  borderSide:
                                      const BorderSide(color: darkPrimaryColor),
                                  borderRadius: BorderRadius.circular(12)),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              hintText: AppLocale.get(AppLocale.password)),
                        ),
                        const SizedBox(
                          height: 25,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 50,
                    width: mediaQuery.width,
                    decoration: const BoxDecoration(
                        color: Colors.yellow,
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(12),
                            bottomRight: Radius.circular(12))),
                    child: MaterialButton(
                      onPressed: () {},
                      child: Text(
                        AppLocale.get(AppLocale.confirmPay),
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  late bool isPressed;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    isPressed = false;
  }

  @override
  Widget build(BuildContext context) {
    isDark = Theme.of(context).brightness == Brightness.dark;

    cartPrice = widget.totalPrices;

    mediaQuery = MediaQuery.sizeOf(context);
    return Directionality(
      textDirection: localization.currentLocale!.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        // appBar: AppBar(
        //   title: Text(
        //     "${AppLocale.get(AppLocale.placeOrder)}",
        //     style: Theme.of(context).textTheme.titleSmall,
        //   ),
        // ),
        body: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                const SizedBox(
                  height: 50,
                ),
                EasyStepper(
                    // activeStepIconColor: Colors.red,
                    // activeStepBorderColor: Colors.red,
                    fitWidth: true,
                    activeStep: 1,
                    finishedStepBackgroundColor: primaryColor,
                    borderThickness: 5,
                    disableScroll: true,
                    showTitle: true,
                    showLoadingAnimation: false,
                    defaultStepBorderType: BorderType.normal,
                    lineStyle: const LineStyle(
                        activeLineColor: primaryColor,
                        finishedLineColor: primaryColor,
                        lineSpace: 2,
                        lineThickness: 2,
                        lineType: LineType.normal,
                        defaultLineColor: darkPrimaryColor),
                    activeStepBorderType: BorderType.normal,
                    activeStepBorderColor: primaryColor,
                    stepRadius: 25,
                    steps: [
                      const EasyStep(
                          icon: Icon(Icons.abc),
                          customStep: Icon(
                            Icons.check_rounded,
                            size: 30,
                            color: lightColor,
                          )),
                      EasyStep(
                          icon: const Icon(Icons.abc),
                          customStep: Text("2",
                              style: Theme.of(context).textTheme.titleSmall)),
                      EasyStep(
                          icon: const Icon(Icons.abc),
                          customStep: Text("3",
                              style: Theme.of(context).textTheme.titleSmall)),
                    ]),
                Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 24, horizontal: 24),
                    width: mediaQuery.width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: isDark ? darkPrimaryColor : lightPrimaryColor),
                    child: Text(
                      "${AppLocale.get(AppLocale.distance)} : ${(widget.dis * 1000).toStringAsFixed(3)} ${AppLocale.get(AppLocale.meter)} ",
                      style: Theme.of(context).textTheme.displayMedium,
                    )),
                const SizedBox(
                  height: 15,
                ),
                Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 24, horizontal: 24),
                    width: mediaQuery.width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: isDark ? darkPrimaryColor : lightPrimaryColor),
                    child: Text(
                      "${AppLocale.get(AppLocale.duration)} : ${((widget.time) * 60).toStringAsFixed(3)} ${AppLocale.get(AppLocale.minute)} ",
                      style: Theme.of(context).textTheme.displayMedium,
                    )),
                const SizedBox(
                  height: 15,
                ),
                const Divider(
                  thickness: 1,
                  color: greyColor,
                ),
                const SizedBox(
                  height: 15,
                ),
                Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 24, horizontal: 24),
                    width: mediaQuery.width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: isDark ? darkPrimaryColor : lightPrimaryColor),
                    child: Text(
                      "${AppLocale.get(AppLocale.cartPrice)}  $cartPrice",
                      style: Theme.of(context).textTheme.displayMedium,
                    )),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
                  width: mediaQuery.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: isDark ? darkPrimaryColor : lightPrimaryColor),
                  child: Text(
                    "${AppLocale.get(AppLocale.deliveryPrice)}  ${(widget.dis * 2).toStringAsFixed(3)} SYP ",
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 24, horizontal: 24),
                    width: mediaQuery.width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: isDark ? darkPrimaryColor : lightPrimaryColor),
                    child: Text(
                      "${AppLocale.get(AppLocale.totalPrice)}  ${((widget.dis * 2) + cartPrice).toStringAsFixed(3)} SYP",
                      style: Theme.of(context).textTheme.displayMedium,
                    )),
                const SizedBox(
                  height: 15,
                ),
                const Divider(
                  thickness: 1,
                  color: greyColor,
                ),
                const SizedBox(
                  height: 15,
                ),
                Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 24, horizontal: 24),
                    width: mediaQuery.width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: isDark ? darkPrimaryColor : lightPrimaryColor),
                    child: Text(
                      "${AppLocale.get(AppLocale.payMethod)}  ${widget.payWay == AppLocale.get(AppLocale.syriatel) ? ': Syriatel' : widget.payWay == AppLocale.get(AppLocale.mtn) ? ': Mtn' : ': Cash'}",
                      style: Theme.of(context).textTheme.displayMedium,
                    )),
                const SizedBox(
                  height: 30,
                ),
                InkWell(
                  onTap: () async {
                    if (widget.payWay == AppLocale.get(AppLocale.syriatel)) {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PayPage(
                              del: widget.del,
                              point: widget.point,
                              cart: widget.cart,
                              dis: widget.dis,
                              payWay: widget.payWay,
                              time: widget.time,
                              totalPrices: widget.totalPrices,
                            ),
                          ));
                    } else if (widget.payWay == AppLocale.get(AppLocale.mtn)) {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PayPage(
                              del: widget.del,
                              point: widget.point,
                              cart: widget.cart,
                              dis: widget.dis,
                              payWay: widget.payWay,
                              time: widget.time,
                              totalPrices: widget.totalPrices,
                            ),
                          ));
                    } else if (widget.payWay == AppLocale.get(AppLocale.bank) ||
                        widget.payWay == AppLocale.get(AppLocale.cash)) {
                      if (isPressed == false) {
                        List<Map<String, dynamic>> myCart = [];
                        List<Map<String, dynamic>> temp = [];

                        for (var element in widget.cart!) {
                          if (element.keys
                              .toSet()
                              .containsAll(['id_pro', 'qun', 'price'])) {
                            temp.add({
                              'product': element['id_pro'],
                              'quantity': element['qun'],
                              'price': element['price'],
                            });
                          }
                        }

                        myCart.addAll(temp);

                        isPressed = await context.read<OrderCubit>().placeOrder(
                            cart: myCart,
                            longitude: widget.point?.longitude,
                            latitude: widget.point?.latitude,
                            paidWay: widget.payWay ==
                                    AppLocale.get(AppLocale.syriatel)
                                ? {"ar": "سيريتل", "en": "SYRIATEL"}
                                : widget.payWay == AppLocale.get(AppLocale.mtn)
                                    ? {"ar": "ام تي ان", "en": "MTN"}
                                    : widget.payWay ==
                                            AppLocale.get(AppLocale.bank)
                                        ? {"ar": "بنك", "en": "BANK"}
                                        : {"ar": "نقدي", "en": "CASH"},
                            withD: widget.del);

                        // Navigator.pop(context);

                        ShowSnakBar().PayedSnakbar(
                            context: context,
                            message2: AppLocale.successPay,
                            message1: "الذهاب الى صفحة الطلبات",
                            onPress: () {});

                        await Future.delayed(Duration(seconds: 2));

                        // Check if the widget is still in the tree
                        if (!mounted) return;

                        // Now it’s safe to navigate
                        navigatorKey.currentState?.pushReplacement(
                            MaterialPageRoute(
                                builder: (context) => const AllOrdersPage()));
                      }
                    }
                  },
                  child: Container(
                    width: mediaQuery.width,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: primaryColor),
                    child: Center(
                      child: Text(
                        AppLocale.get(AppLocale.next),
                        style: Theme.of(context)
                            .textTheme
                            .displayMedium!
                            .copyWith(color: lightColor),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
