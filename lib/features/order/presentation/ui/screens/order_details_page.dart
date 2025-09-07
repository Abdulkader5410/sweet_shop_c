import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/error/failure.dart';
import 'package:sweet_shop_c/features/order/presentation/bloc/order%20bloc/order_bloc.dart';
import 'package:sweet_shop_c/features/order/presentation/bloc/ordercubit/order_cubit.dart';
import 'package:sweet_shop_c/main.dart';

class OrderDetailesPage extends StatefulWidget {
  final List<Map<String, dynamic>>? cart;
  final String? payWay;
  final double totalPrices, dis, time;

  const OrderDetailesPage(
      {super.key,
      required this.cart,
      required this.dis,
      required this.payWay,
      required this.time,
      required this.totalPrices});

  @override
  State<OrderDetailesPage> createState() => _OrderDetailesPageState();
}

class _OrderDetailesPageState extends State<OrderDetailesPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // DatabaseHelper.addOrderDetails({
    //   "n_order ": ,
    //   "total_price ": ,
    //   "time_left ": ,
    //   "time_pre ": ,
    //   "time_del ": ,
    //   "time_fin ": ,
    // });
  }

  late bool isDark;

  @override
  Widget build(BuildContext context) {
    isDark = Theme.of(context).brightness == Brightness.dark;

    context.read<OrderBloc>().add(GetOrderEvent());

    return Directionality(
      textDirection: localization.currentLocale!.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
          appBar: AppBar(
            title: Text(
              AppLocale.get(AppLocale.orderDetailes),
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          body: BlocBuilder<OrderBloc, OrderState1>(
            builder: (context, state) {
              if (state is LoadingOrderState1) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is ErrorOrderState1) {
                return Center(
                  child: Text(state.errMsg),
                );
              } else if (state is LoadedOrderState1) {
                return Column(
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              color: isDark ? darkPrimaryColor : lightColor,
                              borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              Text(
                                AppLocale.get(AppLocale.timeLeft),
                                style: Theme.of(context).textTheme.displaySmall,
                              ),
                              const Divider(
                                height: 5,
                              ),
                              Text(
                                "${widget.time} ${AppLocale.get(AppLocale.minute)}",
                                style:
                                    Theme.of(context).textTheme.displayMedium,
                              ),
                            ],
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                              color: isDark ? darkPrimaryColor : lightColor,
                              borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              Text(
                                AppLocale.get(AppLocale.orderNumber),
                                style: Theme.of(context).textTheme.displaySmall,
                              ),
                              const Divider(
                                height: 5,
                              ),
                              Text(
                                "#wewe",
                                style:
                                    Theme.of(context).textTheme.displayMedium,
                              ),
                            ],
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                              color: isDark ? darkPrimaryColor : lightColor,
                              borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              Text(
                                AppLocale.get(AppLocale.totalPrice),
                                style: Theme.of(context).textTheme.displaySmall,
                              ),
                              const Divider(
                                height: 5,
                              ),
                              Text(
                                "${widget.totalPrices}",
                                style:
                                    Theme.of(context).textTheme.displayMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment:
                              localization.currentLocale!.languageCode == 'ar'
                                  ? CrossAxisAlignment.end
                                  : CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 20,
                            ),
                            SizedBox(
                              child: EasyStepper(
                                  direction: Axis.vertical,
                                  activeStep: 1,
                                  borderThickness: 5,
                                  disableScroll: true,
                                  showTitle: true,
                                  showLoadingAnimation: false,
                                  finishedStepBackgroundColor: primaryColor,
                                  activeStepBorderType: BorderType.normal,
                                  defaultStepBorderType: BorderType.normal,
                                  activeStepBorderColor:
                                      darkPrimaryColor.withOpacity(0.3),
                                  stepRadius: 15,
                                  fitWidth: true,
                                  lineStyle: LineStyle(
                                    lineSpace: 1,
                                    lineLength: 20,
                                    defaultLineColor: darkPrimaryColor,
                                    activeLineColor: darkPrimaryColor.withOpacity(0.3),
                                    lineThickness: 3,
                                    finishedLineColor: primaryColor,
                                    lineType: LineType.normal,
                                  ),
                                  steps: const [
                                    EasyStep(
                                        icon: Icon(Icons.abc),
                                        customStep: Opacity(
                                          opacity: 1,
                                          child: Icon(
                                            Icons.access_time,
                                            color: lightColor,
                                            size: 20,
                                          ),
                                        )),
                                    EasyStep(
                                        icon: Icon(Icons.abc),
                                        customStep: Opacity(
                                          opacity: 0.3,
                                          child: Icon(
                                            Icons.location_on_outlined,
                                            color: darkPrimaryColor,
                                            size: 20,
                                          ),
                                        )),
                                    EasyStep(
                                        icon: Icon(Icons.abc),
                                        customStep: Opacity(
                                          opacity: 0.3,
                                          child: Icon(
                                            Icons.directions_car_outlined,
                                            color: darkPrimaryColor,
                                            size: 20,
                                          ),
                                        )),
                                  ]),
                            ),
                          ],
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 30,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppLocale.get(AppLocale.prepearing),
                                  style:
                                      Theme.of(context).textTheme.displayMedium,
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.timelapse_rounded,
                                      size: 20,
                                    ),
                                    Text(
                                      " 9:10 AM",
                                      textAlign: TextAlign.start,
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayMedium,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 55,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppLocale.get(AppLocale.delivered),
                                  style:
                                      Theme.of(context).textTheme.displayMedium,
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.timelapse_rounded,
                                      size: 20,
                                    ),
                                    Text(
                                      " 9:10 AM",
                                      textAlign: TextAlign.start,
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayMedium,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 55,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppLocale.get(AppLocale.finish),
                                  style:
                                      Theme.of(context).textTheme.displayMedium,
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.timelapse_rounded,
                                      size: 20,
                                    ),
                                    Text(
                                      " 9:10 AM",
                                      textAlign: TextAlign.start,
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayMedium,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                    Text(
                      "Your cart in this order",
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Flexible(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Table(
                            border: TableBorder.all(
                                width: 1,
                                color: primaryColor,
                                style: BorderStyle.solid),
                            children: [
                              ...List.generate(widget.cart!.length + 1,
                                  (index) {
                                return index == 0
                                    ? TableRow(
                                        decoration: BoxDecoration(
                                            color:
                                                primaryColor.withOpacity(0.25)),
                                        children: const [
                                            TableCell(
                                                child: Padding(
                                              padding: EdgeInsets.all(4),
                                              child: Text(" Name"),
                                            )),
                                            TableCell(
                                                child: Padding(
                                              padding: EdgeInsets.all(4),
                                              child: Text(" Size"),
                                            )),
                                            TableCell(
                                                child: Padding(
                                              padding: EdgeInsets.all(4),
                                              child: Text(" Price"),
                                            )),
                                            TableCell(
                                                child: Padding(
                                              padding: EdgeInsets.all(4),
                                              child: Text(" Quntity"),
                                            )),
                                          ])
                                    : TableRow(children: [
                                        TableCell(
                                          child: Padding(
                                            padding: const EdgeInsets.all(4),
                                            child: Text(
                                              " ${widget.cart![index - 1]['name']}",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                          ),
                                        ),
                                        TableCell(
                                          child: Padding(
                                            padding: const EdgeInsets.all(4),
                                            child: Text(
                                              " ${widget.cart![index - 1]['size']}",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                          ),
                                        ),
                                        TableCell(
                                          child: Padding(
                                            padding: const EdgeInsets.all(4),
                                            child: Text(
                                              " ${widget.cart![index - 1]['price']}",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                          ),
                                        ),
                                        TableCell(
                                          child: Padding(
                                            padding: const EdgeInsets.all(4),
                                            child: Text(
                                              " ${widget.cart![index - 1]['qun']}",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                          ),
                                        ),
                                      ]);
                              })
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              } else {
                return const SizedBox.shrink();
              }
            },
          )),
    );
  }
}
