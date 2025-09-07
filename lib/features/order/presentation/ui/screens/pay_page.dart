import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/utilities/snakBar.dart';
import 'package:sweet_shop_c/features/order/presentation/bloc/ordercubit/order_cubit.dart';
import 'package:sweet_shop_c/features/order/presentation/ui/screens/all_orders_page.dart';
import 'package:sweet_shop_c/main.dart';

class PayPage extends StatefulWidget {
  final bool del;
  final LatLng? point;
  final List<Map<String, dynamic>>? cart;
  final String? payWay;
  final double totalPrices, dis, time;
  const PayPage(
      {super.key,
      required this.cart,
      required this.dis,
      required this.payWay,
      required this.time,
      required this.point,
      required this.del,
      required this.totalPrices});

  @override
  State<PayPage> createState() => _PayPageState();
}

class _PayPageState extends State<PayPage> {
  TextEditingController con1 = TextEditingController();
  TextEditingController con2 = TextEditingController();
  TextEditingController con3 = TextEditingController();

  Future<void> showConfirmPay(BuildContext context, int count) async {
    return await showDialog(
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: localization.currentLocale!.languageCode == 'ar'
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: AlertDialog(
            backgroundColor: Theme.of(context).brightness == Brightness.dark
                ? darkPrimaryColor
                : lightColor,
            content: const Column(
              mainAxisSize: MainAxisSize.min,
            ),
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //cancel
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: 50,
                      width: 100,
                      color: Colors.red,
                      child: const Icon(
                        Icons.close,
                        color: lightColor,
                      ),
                    ),
                  ),
                  //confirm
                  GestureDetector(
                    onTap: () async {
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

                      context.read<OrderCubit>().placeOrder(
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

                      Navigator.pop(context);
                      // Navigator.pushReplacement(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (context) => OrderDetailesPage(
                      //         cart: widget.cart,
                      //         dis: widget.dis,
                      //         payWay: widget.payWay,
                      //         time: widget.time,
                      //         totalPrices: widget.totalPrices,
                      //       ),
                      //     ));

                      ShowSnakBar().PayedSnakbar(
                          context: context,
                          message1: AppLocale.successPay,
                          message2: "الذهاب الى صفحة الطلبات",
                          onPress: () {});

                      await Future.delayed(Duration(seconds: 2));

                      // Check if the widget is still in the tree
                      if (!mounted) return;

                      // Now it’s safe to navigate
                      navigatorKey.currentState?.pushReplacement(
                          MaterialPageRoute(
                              builder: (context) => AllOrdersPage()));
                    },
                    child: Container(
                      height: 50,
                      width: 100,
                      color: primaryColor,
                      child: const Icon(
                        Icons.check,
                        color: lightColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
            title: const Text("do you want to pay ?"),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    mediaQuery = MediaQuery.sizeOf(context);
    return Directionality(
      textDirection: localization.currentLocale!.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 50,
                ),
                EasyStepper(
                    fitWidth: true,
                    activeStep: 2,
                    stepRadius: 25,
                    borderThickness: 5,
                    disableScroll: true,
                    showTitle: true,
                    showLoadingAnimation: false,
                    finishedStepBackgroundColor: primaryColor,
                    activeStepBorderType: BorderType.normal,
                    defaultStepBorderType: BorderType.normal,
                    activeStepBorderColor: primaryColor,
                    lineStyle: const LineStyle(
                      lineSpace: 2,
                      defaultLineColor: darkPrimaryColor,
                      activeLineColor: primaryColor,
                      lineThickness: 2,
                      finishedLineColor: primaryColor,
                      lineType: LineType.normal,
                    ),
                    steps: [
                      const EasyStep(
                          icon: Icon(Icons.abc),
                          customStep: Icon(
                            Icons.check,
                            color: lightColor,
                            size: 30,
                          )),
                      const EasyStep(
                          icon: Icon(Icons.abc),
                          customStep: Icon(
                            Icons.check,
                            color: lightColor,
                            size: 30,
                          )),
                      EasyStep(
                          icon: const Icon(Icons.abc),
                          customStep: Text("3",
                              style: Theme.of(context).textTheme.titleSmall)),
                    ]),
                Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(
                              widget.payWay == AppLocale.get(AppLocale.mtn)
                                  ? "assets/images/mtn_logo.jpg"
                                  : "assets/images/Syriatel_logo.png")),
                      borderRadius: BorderRadius.circular(20)),
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 25,
                      ),
                      Container(
                        padding: const EdgeInsets.all(1),
                        child: TextFormField(
                          controller: con1,
                          onChanged: (value) {},
                          style: Theme.of(context).textTheme.displayLarge,
                          decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(
                                  borderSide:
                                      const BorderSide(color: primaryColor),
                                  borderRadius: BorderRadius.circular(12)),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              hintText: AppLocale.get(AppLocale.name)),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Container(
                        padding: const EdgeInsets.all(1),
                        child: TextFormField(
                          keyboardType: TextInputType.number,
                          controller: con2,
                          style: Theme.of(context).textTheme.displayLarge,
                          onChanged: (value) {},
                          decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(
                                  borderSide:
                                      const BorderSide(color: primaryColor),
                                  borderRadius: BorderRadius.circular(12)),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              hintText: AppLocale.get("رقم الحساب")),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Container(
                        padding: const EdgeInsets.all(1),
                        child: TextFormField(
                          controller: con3,
                          style: Theme.of(context).textTheme.displayLarge,
                          decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(
                                  borderSide:
                                      const BorderSide(color: primaryColor),
                                  borderRadius: BorderRadius.circular(12)),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              hintText: AppLocale.get(AppLocale.password)),
                        ),
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                        color: widget.payWay == AppLocale.get(AppLocale.mtn)
                            ? Colors.yellow[700]
                            : Colors.red[700],
                        borderRadius: BorderRadius.all(Radius.circular(12))),
                    height: 60,
                    width: mediaQuery.width,
                    child: MaterialButton(
                      onPressed: () {
                        if (con1.text.isEmpty ||
                            con2.text.isEmpty ||
                            con3.text.isEmpty) {
                          ShowSnakBar().ErrorSnakBar(
                              context: context,
                              message: AppLocale.get(AppLocale.checkOnFields));
                        } else {
                          showConfirmPay(context, 1);
                        }
                      },
                      child: Text(
                        "${AppLocale.get(AppLocale.next)}",
                        style: Theme.of(context)
                            .textTheme
                            .displayLarge!
                            .copyWith(color: lightColor),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
