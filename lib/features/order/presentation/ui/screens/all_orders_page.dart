import 'dart:io';

import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/app_theme/theme%20bloc/theme_bloc.dart';
import 'package:sweet_shop_c/core/app_theme/theme%20bloc/theme_event.dart';
import 'package:sweet_shop_c/core/utilities/snakBar.dart';
import 'package:sweet_shop_c/features/order/presentation/bloc/ordercubit/order_cubit.dart';
import 'package:sweet_shop_c/main.dart';
import '../../bloc/order bloc/order_bloc.dart';

class AllOrdersPage extends StatefulWidget {
  const AllOrdersPage({
    super.key,
  });

  @override
  State<AllOrdersPage> createState() => _AllOrdersPageState();
}

class _AllOrdersPageState extends State<AllOrdersPage> {
  void addNoteDialog(BuildContext context, String idOrder) {
    TextTheme myTextTheme = Theme.of(context).textTheme;

    final noteCuibt = context.read<OrderCubit>();

    showDialog(
      context: context,
      builder: (context) {
        File? currImage;

        return StatefulBuilder(builder: (context, setState1) {
          return SingleChildScrollView(
            child: Directionality(
              textDirection: localization.currentLocale!.languageCode == 'ar'
                  ? TextDirection.rtl
                  : TextDirection.ltr,
              child: AlertDialog(
                content: Container(
                  padding: const EdgeInsets.all(20),
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(12)),
                  width: 300,
                  height: 600,
                  child: Form(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          "أدخل صورة",
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: InkWell(
                            onTap: () async {
                              Map<Permission, PermissionStatus> statuses =
                                  await [
                                Permission.camera,
                                Permission.photos,
                              ].request();
                              if (!(statuses[Permission.camera] !=
                                      PermissionStatus.granted ||
                                  statuses[Permission.phone] !=
                                      PermissionStatus.granted)) {
                                ShowSnakBar().ErrorSnakBar(
                                    context: context,
                                    message: "Permission denied");
                              } else {
                                try {
                                  final pickedImage = await ImagePicker()
                                      .pickImage(source: ImageSource.gallery);
                                  if (pickedImage != null) {
                                    setState1(() {
                                      currImage = File(pickedImage.path);
                                    });

                                    print(
                                        "PATH >>>>>>>>>>>> ${currImage!.path.toString()}");
                                    print(
                                        "URI  >>>>>>>>>>>> ${currImage!.uri.toString()}}");
                                  }

                                  print("pickedImage ${pickedImage!.path}");
                                } catch (ex) {
                                  ShowSnakBar().ErrorSnakBar(
                                      context: context,
                                      message: AppLocale.get(
                                          AppLocale.notSelectPhoto));
                                }
                              }
                            },
                            child: currImage == null
                                ? Image.asset("assets/images/sw1.jpg")
                                : Image.file(
                                    File(currImage!.path),
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                        Center(
                          child: SizedBox(
                            width: 190,
                            child: TextFormField(
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppLocale.get(AppLocale.waringName);
                                }
                                return null;
                              },
                              maxLines: 10,
                              minLines: 1,
                              controller: noteCuibt.noteCon,
                              style: myTextTheme.displaySmall,
                              onSaved: (value) {},
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              cursorHeight: 15,
                              textAlignVertical: TextAlignVertical.bottom,
                              decoration: InputDecoration(
                                  errorStyle: myTextTheme.displaySmall!
                                      .copyWith(color: Colors.red.shade700),
                                  hintStyle: myTextTheme.displaySmall,
                                  hintText: "أدخل الملاحظات"),
                            ),
                          ),
                        ),
                        BlocConsumer<OrderCubit, OrderState>(
                          listener: (context, state) {
                            if (state is NoteSuccess) {
                              context.read<OrderBloc>().add(GetOrderEvent());
                              Navigator.pop(context);
                              ShowSnakBar().MessageSnakBar(
                                  context: context,
                                  message: "تم إضافة الملاحظة بنجاح");
                            } else {}
                          },
                          builder: (context, state) {
                            if (state is NoteLoading) {
                              return const Center(
                                  child: CircularProgressIndicator());
                            } else if (state is NoteSuccess) {
                              return ElevatedButton(
                                  onPressed: () {
                                    context.read<OrderCubit>().addNote(
                                        idOrder: idOrder,
                                        img: currImage!.path.toString());
                                  },
                                  child: Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 4),
                                    child: Text(
                                      "Add",
                                      style: myTextTheme.displayMedium,
                                    ),
                                  ));
                            }

                            return ElevatedButton(
                                onPressed: () {
                                  context.read<OrderCubit>().addNote(
                                      idOrder: idOrder,
                                      img: currImage!.path.toString());
                                },
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 4),
                                  child: Text(
                                    "Add",
                                    style: myTextTheme.displayMedium,
                                  ),
                                ));
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        });
      },
    );
  }

  String formateMinutes(int min) {
    if (min < 0) {
      return "0 دقيقة";
    }
    int hours = min ~/ 60;
    int m = min & 60;

    if (hours == 0) {
      return "$m دقيقة";
    } else if (m == 0) {
      return "$hours ${hours == 1 ? "ساعة" : "ساعات"} ";
    } else {
      return "$hours ${hours == 1 ? "ساعة" : "ساعات"} و $m دقيقة";
    }
  }

  late bool isDark;
  @override
  Widget build(BuildContext context) {
    isDark = Theme.of(context).brightness == Brightness.dark;

    mediaQuery = MediaQuery.sizeOf(context);
    context.read<OrderBloc>().add(GetOrderEvent());

    final isAr = localization.currentLocale!.languageCode == 'ar';

    return Directionality(
      textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
          appBar: AppBar(
            title: Text(
              AppLocale.get(AppLocale.orders),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            actions: [
              IconButton(
                  onPressed: () {
                    setState(() {});
                  },
                  icon: const Icon(Icons.refresh))
            ],
          ),
          body: SizedBox(
            child: BlocBuilder<OrderBloc, OrderState1>(
              builder: (context, state) {
                if (state is LoadingOrderState1) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state is ErrorOrderState1) {
                  return const Center(
                    child: Text("No Orders"),
                  );
                } else if (state is LoadedOrderState1) {
                  if (state.orders != null) {
                    Stream<LoadedOrderState1>? orderStream =
                        Stream.value(state);

                    print("sTATE IS :: >> :: >> ${state.orders!.doc}");
                    return InkWell(
                      onTap: () {
                        if (Theme.of(context).brightness == Brightness.dark) {
                          context.read<ThemeBloc>().add(
                              ChangeThemeEvent(myThemes: MyThemes.values[0]));
                          setState(() {
                            isDark = true;
                          });
                        } else if (Theme.of(context).brightness ==
                            Brightness.light) {
                          context.read<ThemeBloc>().add(
                              ChangeThemeEvent(myThemes: MyThemes.values[1]));
                          setState(() {
                            isDark = false;
                          });
                        }
                      },
                      child: StreamBuilder<LoadedOrderState1>(
                          initialData: state,
                          stream: orderStream,
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const Center(
                                  child: CircularProgressIndicator());
                            } else if (snapshot.hasData) {
                              return SizedBox.expand(
                                child: ListView.builder(
                                  itemCount: state.orders!.results,
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) {
                                    return SizedBox(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12, horizontal: 12),
                                        child: Container(
                                          decoration: BoxDecoration(
                                              color: isDark
                                                  ? darkPrimaryColor
                                                  : lightPrimaryColor,
                                              borderRadius:
                                                  BorderRadius.circular(12)),
                                          margin: const EdgeInsets.symmetric(
                                              vertical: 12),
                                          child: Column(
                                            children: [
                                              const SizedBox(
                                                height: 20,
                                              ),
                                              Wrap(
                                                spacing: 10,
                                                runSpacing: 10,
                                                alignment: WrapAlignment.center,
                                                crossAxisAlignment:
                                                    WrapCrossAlignment.start,
                                                runAlignment:
                                                    WrapAlignment.start,
                                                direction: Axis.horizontal,
                                                children: [
                                                  Container(
                                                    width: mediaQuery.width / 3,
                                                    decoration: BoxDecoration(
                                                        color: isDark
                                                            ? darkPrimaryColor
                                                            : lightColor,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12)),
                                                    padding:
                                                        const EdgeInsets.all(
                                                            12),
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                          AppLocale.get(
                                                              AppLocale
                                                                  .orderNumber),
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .displaySmall,
                                                        ),
                                                        const SizedBox(
                                                          height: 10,
                                                        ),
                                                        Text(
                                                          "# ${state.orders!.doc![index].id.substring(16, 24)}",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .displaySmall,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Container(
                                                    width: mediaQuery.width / 2,
                                                    decoration: BoxDecoration(
                                                        color: isDark
                                                            ? darkPrimaryColor
                                                            : lightColor,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12)),
                                                    padding:
                                                        const EdgeInsets.all(
                                                            12),
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                          AppLocale.get(
                                                              AppLocale
                                                                  .timeLeft),
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .displaySmall,
                                                        ),
                                                        const SizedBox(
                                                          height: 10,
                                                        ),
                                                        Text(
                                                          formateMinutes(state
                                                              .orders!
                                                              .doc![index]
                                                              .duration
                                                              .round()),
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .displaySmall,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Container(
                                                    width: mediaQuery.width / 3,
                                                    decoration: BoxDecoration(
                                                        color: isDark
                                                            ? darkPrimaryColor
                                                            : lightColor,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12)),
                                                    padding:
                                                        const EdgeInsets.all(
                                                            12),
                                                    child: Column(
                                                      children: [
                                                        Text(
                                                          AppLocale.get(
                                                              AppLocale
                                                                  .totalPrice),
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .displaySmall,
                                                        ),
                                                        const SizedBox(
                                                          height: 10,
                                                        ),
                                                        Text(
                                                          localization.currentLocale!
                                                                      .languageCode ==
                                                                  'ar'
                                                              ? "${double.parse(state.orders!.doc![index].total.toString()).round()} ل.س"
                                                              : "${double.parse(state.orders!.doc![index].total.toString()).round()} SYP",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .displaySmall,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  state.orders!.doc![index]
                                                              .priceExtesion !=
                                                          0
                                                      ? Container(
                                                          width:
                                                              mediaQuery.width /
                                                                  3,
                                                          decoration: BoxDecoration(
                                                              color: isDark
                                                                  ? darkPrimaryColor
                                                                  : lightColor,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          12)),
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(12),
                                                          child: Column(
                                                            children: [
                                                              Text(
                                                                "سعر الإضافات",
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .displaySmall,
                                                              ),
                                                              const SizedBox(
                                                                height: 10,
                                                              ),
                                                              Text(
                                                                localization.currentLocale!
                                                                            .languageCode ==
                                                                        'ar'
                                                                    ? "${double.parse(state.orders!.doc![index].priceExtesion.toString()).round()} ل.س"
                                                                    : "${double.parse(state.orders!.doc![index].priceExtesion.toString()).round()} SYP",
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .displaySmall,
                                                              ),
                                                            ],
                                                          ),
                                                        )
                                                      : const SizedBox(
                                                          height: 0,
                                                          width: 0,
                                                        )
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  Column(
                                                    crossAxisAlignment: localization
                                                                .currentLocale!
                                                                .languageCode ==
                                                            'ar'
                                                        ? CrossAxisAlignment.end
                                                        : CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const SizedBox(
                                                        height: 20,
                                                      ),
                                                      SizedBox(
                                                        child: EasyStepper(
                                                            direction:
                                                                Axis.vertical,
                                                            activeStep: snapshot.data!.orders!.doc![index].status['ar'] ==
                                                                    AppLocale.get(
                                                                        AppLocale
                                                                            .prepearing)
                                                                ? 1
                                                                : snapshot.data!.orders!.doc![index].status['ar'] ==
                                                                        AppLocale.get(AppLocale
                                                                            .delivered)
                                                                    ? 2
                                                                    : 3,
                                                            borderThickness: 2,
                                                            disableScroll: true,
                                                            showTitle: true,
                                                            showLoadingAnimation:
                                                                false,
                                                            finishedStepBackgroundColor:
                                                                primaryColor,
                                                            unreachedStepBorderColor:
                                                                isDark
                                                                    ? greyColor
                                                                    : greyColor,
                                                            activeStepBorderType:
                                                                BorderType
                                                                    .normal,
                                                            defaultStepBorderType:
                                                                BorderType
                                                                    .normal,
                                                            activeStepBorderColor: isDark
                                                                ? lightColor.withOpacity(
                                                                    0.3)
                                                                : darkPrimaryColor.withOpacity(
                                                                    0.3),
                                                            stepRadius: 15,
                                                            unreachedStepIconColor:
                                                                isDark
                                                                    ? lightColor
                                                                    : darkPrimaryColor,
                                                            fitWidth: true,
                                                            lineStyle: LineStyle(
                                                              lineSpace: 1,
                                                              lineLength: 20,
                                                              defaultLineColor:
                                                                  isDark
                                                                      ? lightColor
                                                                      : greyColor,
                                                              activeLineColor: isDark
                                                                  ? lightColor
                                                                      .withOpacity(
                                                                          0.5)
                                                                  : greyColor
                                                                      .withOpacity(
                                                                          0.5),
                                                              lineThickness: 3,
                                                              finishedLineColor:
                                                                  primaryColor,
                                                              lineType: LineType
                                                                  .normal,
                                                            ),
                                                            steps: const [
                                                              EasyStep(
                                                                  icon: Icon(
                                                                      Icons
                                                                          .abc),
                                                                  customStep:
                                                                      Opacity(
                                                                    opacity: 1,
                                                                    child: Icon(
                                                                      Icons
                                                                          .access_time,
                                                                      color:
                                                                          lightColor,
                                                                      size: 20,
                                                                    ),
                                                                  )),
                                                              EasyStep(
                                                                  icon: Icon(
                                                                      Icons
                                                                          .abc),
                                                                  customStep:
                                                                      Opacity(
                                                                    opacity: 1,
                                                                    child: Icon(
                                                                      Icons
                                                                          .location_on_outlined,
                                                                      color:
                                                                          lightColor,
                                                                      size: 20,
                                                                    ),
                                                                  )),
                                                              EasyStep(
                                                                  icon: Icon(
                                                                      Icons
                                                                          .abc),
                                                                  customStep:
                                                                      Opacity(
                                                                    opacity: 1,
                                                                    child: Icon(
                                                                      Icons
                                                                          .directions_car_outlined,
                                                                      color:
                                                                          lightColor,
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
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const SizedBox(
                                                        height: 30,
                                                      ),
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            AppLocale.get(
                                                                AppLocale
                                                                    .prepearing),
                                                            style: Theme.of(
                                                                    context)
                                                                .textTheme
                                                                .displayMedium,
                                                          ),
                                                          const SizedBox(
                                                            height: 5,
                                                          ),
                                                          Row(
                                                            children: [
                                                              Text(
                                                                snapshot.data!.orders!.doc![index].status[
                                                                            'ar'] ==
                                                                        AppLocale.get(AppLocale
                                                                            .prepearing)
                                                                    ? snapshot
                                                                        .data!
                                                                        .orders!
                                                                        .doc![
                                                                            index]
                                                                        .updatedAt
                                                                        .toString()
                                                                        .split(
                                                                            'T')
                                                                        .last
                                                                        .split(
                                                                            '.')
                                                                        .first
                                                                    : " ",
                                                                textAlign:
                                                                    TextAlign
                                                                        .start,
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .displaySmall,
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(
                                                        height: 55,
                                                      ),
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            AppLocale.get(
                                                                AppLocale
                                                                    .delivered),
                                                            style: Theme.of(
                                                                    context)
                                                                .textTheme
                                                                .displayMedium,
                                                          ),
                                                          const SizedBox(
                                                            height: 5,
                                                          ),
                                                          Row(
                                                            children: [
                                                              Text(
                                                                snapshot.data!.orders!.doc![index].status[
                                                                            'ar'] ==
                                                                        AppLocale.get(AppLocale
                                                                            .delivered)
                                                                    ? snapshot
                                                                        .data!
                                                                        .orders!
                                                                        .doc![
                                                                            index]
                                                                        .updatedAt
                                                                        .toString()
                                                                        .split(
                                                                            'T')
                                                                        .last
                                                                        .split(
                                                                            '.')
                                                                        .first
                                                                    : " ",
                                                                textAlign:
                                                                    TextAlign
                                                                        .start,
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .displaySmall,
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(
                                                        height: 55,
                                                      ),
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            AppLocale.get(
                                                                AppLocale
                                                                    .finish),
                                                            style: Theme.of(
                                                                    context)
                                                                .textTheme
                                                                .displayMedium,
                                                          ),
                                                          const SizedBox(
                                                            height: 5,
                                                          ),
                                                          Row(
                                                            children: [
                                                              Text(
                                                                snapshot.data!.orders!.doc![index].status[
                                                                            'ar'] ==
                                                                        AppLocale.get(AppLocale
                                                                            .finish)
                                                                    ? snapshot
                                                                        .data!
                                                                        .orders!
                                                                        .doc![
                                                                            index]
                                                                        .updatedAt
                                                                        .toString()
                                                                        .split(
                                                                            'T')
                                                                        .last
                                                                        .split(
                                                                            '.')
                                                                        .first
                                                                    : " ",
                                                                textAlign:
                                                                    TextAlign
                                                                        .start,
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .displaySmall,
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
                                                AppLocale.get(
                                                    AppLocale.yourcartInOrder),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displayLarge,
                                              ),
                                              const SizedBox(
                                                height: 10,
                                              ),
                                              SizedBox(
                                                height: 150,
                                                child: SingleChildScrollView(
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: Table(
                                                      border: TableBorder.all(
                                                          width: 1,
                                                          color: isDark
                                                              ? lightPrimaryColor
                                                                  .withOpacity(
                                                                      0.5)
                                                              : darkPrimaryColor
                                                                  .withOpacity(
                                                                      0.5),
                                                          style: BorderStyle
                                                              .solid),
                                                      children: [
                                                        ...List.generate(
                                                            state
                                                                    .orders!
                                                                    .doc![index]
                                                                    .cart
                                                                    .length +
                                                                1, (cartIndex) {
                                                          print('''  cartINDEX
                                                              ${cartIndex} ''');

                                                          return cartIndex == 0
                                                              ? TableRow(
                                                                  decoration: BoxDecoration(
                                                                      color: primaryColor
                                                                          .withOpacity(
                                                                              0.25)),
                                                                  children: [
                                                                      TableCell(
                                                                          child:
                                                                              Padding(
                                                                        padding: const EdgeInsets
                                                                            .all(
                                                                            4),
                                                                        child:
                                                                            Text(
                                                                          AppLocale.get(
                                                                              AppLocale.name),
                                                                          style: Theme.of(context)
                                                                              .textTheme
                                                                              .displaySmall,
                                                                        ),
                                                                      )),
                                                                      TableCell(
                                                                          child:
                                                                              Padding(
                                                                        padding: const EdgeInsets
                                                                            .all(
                                                                            4),
                                                                        child:
                                                                            Text(
                                                                          AppLocale.get(
                                                                              AppLocale.price),
                                                                          style: Theme.of(context)
                                                                              .textTheme
                                                                              .displaySmall,
                                                                        ),
                                                                      )),
                                                                      TableCell(
                                                                          child:
                                                                              Padding(
                                                                        padding: const EdgeInsets
                                                                            .all(
                                                                            4),
                                                                        child:
                                                                            Text(
                                                                          AppLocale.get(
                                                                              AppLocale.quntity),
                                                                          style: Theme.of(context)
                                                                              .textTheme
                                                                              .displaySmall,
                                                                        ),
                                                                      )),
                                                                      TableCell(
                                                                          child:
                                                                              Padding(
                                                                        padding: const EdgeInsets
                                                                            .all(
                                                                            4),
                                                                        child:
                                                                            Text(
                                                                          AppLocale.get(
                                                                              AppLocale.totalPrice),
                                                                          style: Theme.of(context)
                                                                              .textTheme
                                                                              .displaySmall,
                                                                        ),
                                                                      )),
                                                                    ])
                                                              : TableRow(
                                                                  children: [
                                                                      TableCell(
                                                                        child:
                                                                            Padding(
                                                                          padding: const EdgeInsets
                                                                              .all(
                                                                              4),
                                                                          child:
                                                                              Text(
                                                                            "${state.orders!.doc![index].cart[cartIndex - 1]['product']['name']['ar']}",
                                                                            style:
                                                                                Theme.of(context).textTheme.displaySmall,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      TableCell(
                                                                        child:
                                                                            Padding(
                                                                          padding: const EdgeInsets
                                                                              .all(
                                                                              4),
                                                                          child:
                                                                              Text(
                                                                            "${state.orders!.doc![index].cart[cartIndex - 1]['price'] / state.orders!.doc![index].cart[cartIndex - 1]['quantity']}",
                                                                            style:
                                                                                Theme.of(context).textTheme.displaySmall,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      TableCell(
                                                                        child:
                                                                            Padding(
                                                                          padding: const EdgeInsets
                                                                              .all(
                                                                              4),
                                                                          child:
                                                                              Text(
                                                                            "${state.orders!.doc![index].cart[cartIndex - 1]['quantity']}",
                                                                            style:
                                                                                Theme.of(context).textTheme.displaySmall,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      TableCell(
                                                                        child:
                                                                            Padding(
                                                                          padding: const EdgeInsets
                                                                              .all(
                                                                              4),
                                                                          child:
                                                                              Text(
                                                                            "${state.orders!.doc![index].cart[cartIndex - 1]['price']}",
                                                                            style:
                                                                                Theme.of(context).textTheme.displaySmall,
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
                                              const SizedBox(
                                                height: 20,
                                              ),
                                              InkWell(
                                                onTap: () {
                                                  if (state.orders!.doc![index]
                                                          .status['ar'] ==
                                                      "تحضير") {
                                                    addNoteDialog(
                                                        context,
                                                        state.orders!
                                                            .doc![index].id);
                                                  } else {
                                                    ShowSnakBar().ErrorSnakBar(
                                                        context: context,
                                                        message:
                                                            "هذا الطلب قيد التوصيل أو قد اكتمل");
                                                  }
                                                },
                                                child: Center(
                                                  child: Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 16,
                                                        vertical: 4),
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12),
                                                        border: Border.all(
                                                            color: primaryColor,
                                                            width: 1)),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceAround,
                                                      children: [
                                                        const Icon(Icons
                                                            .add_circle_outline_rounded),
                                                        Text(
                                                          AppLocale.addNote,
                                                          style: Theme.of(
                                                                  context)
                                                              .textTheme
                                                              .displayMedium,
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              );
                            } else {
                              return const SizedBox.shrink();
                            }
                          }),
                    );
                  } else {
                    print("STATE IS NULL");
                    return const SizedBox();
                  }
                } else {
                  return const SizedBox();
                }
              },
            ),
          )),
    );
  }
}
