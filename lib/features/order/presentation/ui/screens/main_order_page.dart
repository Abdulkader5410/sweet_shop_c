import 'dart:developer';
import 'dart:math';

import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geocoding/geocoding.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/features/order/presentation/ui/screens/finish_order_page.dart';
import 'package:sweet_shop_c/main.dart';
import 'package:latlong2/latlong.dart';

class MainOrderPage extends StatefulWidget {
  final List<Map<String, dynamic>> cart;
  final double totalPrices;
  const MainOrderPage(
      {super.key, required this.cart, required this.totalPrices});

  @override
  State<MainOrderPage> createState() => _MainOrderPageState();
}

class _MainOrderPageState extends State<MainOrderPage> {
  late bool isDelivery = false;

  bool isM = false;
  bool isS = false;
  bool isC = true;
  bool isB = false;

  double? lat, long;
  LatLng? selectedLocation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  // Future<void> getLocationInfo(double lat, double lon) async {
  //   try {
  //     List<Placemark> markers = await placemarkFromCoordinates(lat, lon);
  //     print("${markers[0]}");

  //     if (markers.isNotEmpty) {
  //       print("${markers[0].country}");
  //       print("${markers[0].locality}");
  //       print("${markers[0].name}");
  //       print("${markers[0].street}");
  //       print("${markers[0].subLocality}");
  //     }
  //   } on Exception catch (e) {
  //     print(e);
  //   }
  // }

  double calcDis(la1, la2, lo1, lo2) {
    var p = 0.01745329251;
    var c = cos;
    var a = 0.5 -
        c((la2 - la1) * p) / 2 +
        c(la1 * p) * c(la2 * p) * (1 - c((lo2 - lo1) * p)) / 2;
    return 12742 * asin(sqrt(a));
  }

  double dis = 0.0;
  double time = 0.0;

  late bool isDark;

  @override
  Widget build(BuildContext context) {
    isDark = Theme.of(context).brightness == Brightness.dark;
    mediaQuery = MediaQuery.sizeOf(context);
    return Directionality(
      textDirection: localization.currentLocale!.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.all(10),
            child: Column(
              children: [
                const SizedBox(
                  height: 50,
                ),
                EasyStepper(
                    fitWidth: true,
                    activeStep: 0,
                    finishedStepBackgroundColor: primaryColor,
                    borderThickness: 5,
                    disableScroll: true,
                    showTitle: true,
                    showLoadingAnimation: false,
                    defaultStepBorderType: BorderType.normal,
                    lineStyle: LineStyle(
                        activeLineColor: primaryColor,
                        finishedLineColor: primaryColor,
                        lineSpace: 2,
                        lineThickness: 2,
                        lineType: LineType.normal,
                        defaultLineColor:
                            isDark ? lightColor : darkPrimaryColor),
                    activeStepBorderType: BorderType.normal,
                    activeStepBorderColor: primaryColor,
                    stepRadius: 25,
                    steps: [
                      EasyStep(
                          icon: const Icon(Icons.abc),
                          customStep: Text("1",
                              style: Theme.of(context).textTheme.titleSmall)),
                      EasyStep(
                          icon: const Icon(Icons.abc),
                          customStep: Text("2",
                              style: Theme.of(context).textTheme.titleSmall)),
                      EasyStep(
                          icon: const Icon(Icons.abc),
                          customStep: Text("3",
                              style: Theme.of(context).textTheme.titleSmall)),
                    ]),
                const SizedBox(
                  height: 20,
                ),
                CheckboxListTile.adaptive(
                  side: const BorderSide(width: 1),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  tileColor: isDark ? darkPrimaryColor : lightPrimaryColor,
                  checkColor: lightColor,
                  activeColor: darkPrimaryColor,
                  checkboxShape: RoundedRectangleBorder(
                      side: BorderSide(
                          width: 3,
                          strokeAlign: 1,
                          color: isDark ? lightColor : darkPrimaryColor)),
                  value: isDelivery,
                  onChanged: (value) {
                    setState(() {
                      if (value!) {
                        isDelivery = true;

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
                                            BorderRadius.circular(12)),
                                    width: 100,
                                    height: 100,
                                    child: const CircularProgressIndicator(
                                      color: primaryColor,
                                    )));
                          },
                        );
                        Future.delayed(
                          const Duration(seconds: 4),
                          () {
                            Navigator.pop(context);
                          },
                        );
                      } else {
                        isDelivery = false;
                      }
                    });
                  },
                  title: Text(
                    AppLocale.get(AppLocale.withDelevieryTitle),
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  subtitle: Text(
                    AppLocale.get(AppLocale.withDelevieryInfo),
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Visibility(
                  visible: isDelivery,
                  child: SizedBox(
                    height: 350,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: FlutterMap(
                        options: MapOptions(
                          keepAlive: true,
                          initialCenter: const LatLng(36.20, 37.15),
                          initialZoom: 5.5,
                          onTap: (tapPosition, point) async {
                            setState(() {
                              selectedLocation = point;
                              print(
                                  "point.latitude ${point.latitude}  ,  point.longitude ${point.longitude}");
                              dis = calcDis(36.20, point.latitude, 37.15,
                                  point.longitude);
                              time = dis / 20;
                            });
                            // getLocationInfo(point.latitude, point.longitude);
                          },
                        ),
                        children: [
                          TileLayer(
                            errorImage: const AssetImage(
                              "assets/images/syria.png",
                            ),
                            urlTemplate:
                                'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName: ' com.example.sweet_shop_c',
                          ),
                          MarkerLayer(markers: [
                            Marker(
                                point: selectedLocation == null
                                    ? const LatLng(36.20, 37.15)
                                    : selectedLocation!,
                                child: const Icon(
                                  Icons.location_on,
                                  color: Colors.red,
                                ))
                          ])
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                // Visibility(
                //     visible: true,
                //     child: Container(
                //         padding: const EdgeInsets.all(16),
                //         decoration: BoxDecoration(
                //             borderRadius: BorderRadius.circular(12),
                //             color: lightColor),
                //         child: Text(
                //           AppLocale.get(AppLocale.yourLocation),
                //           style: Theme.of(context).textTheme.displayMedium,
                //         ))),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: isDark ? darkPrimaryColor : lightPrimaryColor),
                  child: ExpansionTile(
                    collapsedIconColor: primaryColor,
                    iconColor: primaryColor,
                    shape: LinearBorder.none,
                    title: Text(
                      AppLocale.get(AppLocale.payMethod),
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    children: [
                      Divider(
                        color: isDark ? darkPrimaryColor : lightColor,
                        thickness: 3,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          // Text(
                          //   AppLocale.get(AppLocale.syriatel),
                          //   style: Theme.of(context).textTheme.displayMedium,
                          // ),
                          // Text(
                          //   AppLocale.get(AppLocale.bank),
                          //   style: Theme.of(context).textTheme.displayMedium,
                          // ),
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: isDark ? darkPrimaryColor : lightColor),
                            width: 150,
                            child: CheckboxListTile.adaptive(
                              side: const BorderSide(width: 1),
                              activeColor: primaryColor,
                              tileColor: isDark ? darkPrimaryColor : lightColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              value: isS,
                              onChanged: (value) {
                                setState(() {
                                  if (value!) {
                                    isS = true;
                                    isM = false;
                                    isC = false;
                                    isB = false;
                                  } else {
                                    isS = false;
                                  }
                                });
                              },
                              title: Text(
                                AppLocale.get(AppLocale.syriatel),
                                style:
                                    Theme.of(context).textTheme.displayMedium,
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: isDark ? darkPrimaryColor : lightColor),
                            width: 150,
                            child: CheckboxListTile.adaptive(
                              side: const BorderSide(width: 1),
                              activeColor: primaryColor,
                              tileColor: isDark ? darkPrimaryColor : lightColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              value: isB,
                              onChanged: (value) {
                                setState(() {
                                  if (value!) {
                                    isB = true;
                                    isM = false;
                                    isC = false;
                                    isS = false;
                                  } else {
                                    isB = false;
                                  }
                                });
                              },
                              title: Text(
                                AppLocale.get(AppLocale.bank),
                                style:
                                    Theme.of(context).textTheme.displayMedium,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 25,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: isDark ? darkPrimaryColor : lightColor),
                            width: 150,
                            child: CheckboxListTile.adaptive(
                              side: const BorderSide(width: 1),
                              activeColor: primaryColor,
                              tileColor: isDark ? darkPrimaryColor : lightColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              value: isM,
                              onChanged: (value) {
                                setState(() {
                                  if (value!) {
                                    isS = false;
                                    isM = true;
                                    isC = false;
                                    isB = false;
                                  } else {
                                    isM = false;
                                  }
                                });
                              },
                              title: Text(
                                AppLocale.get(AppLocale.mtn),
                                style:
                                    Theme.of(context).textTheme.displayMedium,
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: isDark ? darkPrimaryColor : lightColor),
                            width: 150,
                            child: CheckboxListTile.adaptive(
                              side: const BorderSide(width: 1),
                              activeColor: primaryColor,
                              tileColor: isDark ? darkPrimaryColor : lightColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              value: isC,
                              onChanged: (value) {
                                setState(() {
                                  if (value!) {
                                    isC = true;
                                    isM = false;
                                    isS = false;
                                    isB = false;
                                  } else {
                                    isC = false;
                                  }
                                });
                              },
                              title: Text(
                                AppLocale.get(AppLocale.cash),
                                style:
                                    Theme.of(context).textTheme.displayMedium,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 20,
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                InkWell(
                  onTap: () {
                    print("selectedLocation ||||||||||||| $selectedLocation");

                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FinishOrderPage(
                              del: isDelivery,
                              point: selectedLocation,
                              dis: dis,
                              time: time,
                              totalPrices: widget.totalPrices,
                              cart: widget.cart,
                              payWay: isS
                                  ? AppLocale.get(AppLocale.syriatel)
                                  : isM
                                      ? AppLocale.get(AppLocale.mtn)
                                      : isB
                                          ? AppLocale.get(AppLocale.bank)
                                          : null),
                        ));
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
                            .copyWith(
                                color: isDark ? darkPrimaryColor : lightColor),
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
