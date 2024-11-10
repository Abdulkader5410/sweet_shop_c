import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/database/db.dart';
import 'package:sweet_shop_c/core/utilities/snakBar.dart';
import 'package:sweet_shop_c/features/cart/cart%20cubit/cart_cubit.dart';
import 'package:sweet_shop_c/features/cart/model/cart_model.dart';
import 'package:sweet_shop_c/features/product/presentation/bloc/prod%20bloc/prod_bloc.dart';
import 'package:sweet_shop_c/features/product/presentation/bloc/prod%20bloc/prod_state.dart';
import 'package:sweet_shop_c/features/product/presentation/cubit/prod_cubit.dart';
import 'package:sweet_shop_c/features/product/presentation/ui/screens/products_screen.dart';
import 'package:sweet_shop_c/main.dart';

class ProdDetailsPage extends StatefulWidget {
  final String idProd;
  final String nameOfCateg;
  final String idOfCateg;

  const ProdDetailsPage(
      {super.key,
      required this.idProd,
      required this.idOfCateg,
      required this.nameOfCateg});

  @override
  State<ProdDetailsPage> createState() => _ProdDetailsPageState();
}

class _ProdDetailsPageState extends State<ProdDetailsPage> {
  SizeProdCubit sizeCubit = SizeProdCubit();

  late bool isSmall, isMid, isBig;

  Future<int> _addToCart(
      {required String id,
      required String name,
      required String image,
      required dynamic price}) async {
    return await DatabaseHelper.addCart(
        CartModel(id: id, name: name, image: image, price: price).toJson());
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    context.read<ProdBloc>().add(GetProDetailsEvent(id: widget.idProd));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: localization.currentLocale!.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: PopScope(
        canPop: false,
        child: Scaffold(
          body: BlocBuilder<ProdBloc, ProdState>(
            builder: (context, state) {
              if (state is LoadingProdState) {
                return const CircularProgressIndicator();
              } else if (state is LoadedOneProdState) {
                log("state ${state.prod.doc}");
                return Expanded(
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          color:
                              Theme.of(context).brightness == Brightness.light
                                  ? lightColor
                                  : darkColor,
                          width: MediaQuery.sizeOf(context).width,
                          height: MediaQuery.sizeOf(context).height,
                          child: Stack(
                            children: [
                              SizedBox(
                                width: MediaQuery.sizeOf(context).width,
                                height: 350,
                                child: const ModelViewer(
                                  src: "assets/images/cake.glb",
                                  alt: "3D Model of a cake",
                                  autoPlay: false,
                                  autoRotate: false,
                                  cameraControls: true,
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                top: 350,
                                left: 0,
                                right: 0,
                                child: Container(
                                  decoration: BoxDecoration(
                                      boxShadow: const [
                                        BoxShadow(
                                            blurRadius: 20,
                                            offset: Offset(0, -0.5),
                                            color: darkColor)
                                      ],
                                      color: Theme.of(context).brightness ==
                                              Brightness.light
                                          ? lightColor
                                          : darkPrimaryColor,
                                      borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(35),
                                          topRight: Radius.circular(35))),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 24, vertical: 16),
                                    child: SingleChildScrollView(
                                      physics: const BouncingScrollPhysics(),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          Text(
                                            localization.currentLocale!
                                                        .languageCode ==
                                                    'ar'
                                                ? state.prod.doc['name']['ar']
                                                : state.prod.doc['name']['en'],
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium,
                                          ),
                                          const SizedBox(
                                            height: 20,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              SizedBox(
                                                child: RatingBar.builder(
                                                  ignoreGestures: true,
                                                  allowHalfRating: true,
                                                  initialRating: double.parse(
                                                      "${state.prod.doc['ratingsAverage']!}"),
                                                  itemSize: 20,
                                                  itemBuilder:
                                                      (context, index) =>
                                                          const Icon(
                                                    Icons.star,
                                                    size: 15,
                                                  ),
                                                  onRatingUpdate: (value) {},
                                                ),
                                              ),
                                              Text(
                                                "${state.prod.doc['price']['en']!} \$",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleSmall,
                                              )
                                            ],
                                          ),
                                          const SizedBox(
                                            height: 20,
                                          ),

                                          Text(
                                            "وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف  لمنتج وصف المنتج ",
                                            style: Theme.of(context)
                                                .textTheme
                                                .displayMedium,
                                          ),

                                          // ExpansionTile(
                                          //   tilePadding: const EdgeInsets.all(0),
                                          //   dense: false,
                                          //   expandedAlignment: Alignment.center,
                                          //   expansionAnimationStyle: AnimationStyle(
                                          //       curve: Curves.bounceOut),
                                          //   childrenPadding:
                                          //       const EdgeInsets.only(left: 0),
                                          //   backgroundColor: lightColor,
                                          //   shape: LinearBorder.none,
                                          //   iconColor: darkPrimaryColor,
                                          //   collapsedShape: LinearBorder.none,
                                          //   collapsedIconColor: primaryColor,
                                          //   title: Text(
                                          //     "Description of productDescription productDescription",
                                          //     style: Theme.of(context)
                                          //         .textTheme
                                          //         .displayMedium,
                                          //   ),
                                          //   children: const [
                                          //     Center(
                                          //       child: Text(
                                          //         "ion oDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of product",
                                          //       ),
                                          //     )
                                          //   ],
                                          // ),
                                          const SizedBox(
                                            height: 20,
                                          ),

                                          BlocBuilder<SizeProdCubit, bool>(
                                            bloc: sizeCubit,
                                            builder: (context, state) {
                                              return Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    localization.currentLocale!
                                                                .languageCode ==
                                                            'ar'
                                                        ? AppLocale.ar['size']
                                                        : AppLocale.en['size'],
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .displayLarge,
                                                  ),
                                                  ChoiceChip(
                                                    label: Text(
                                                      "صغير",
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .displaySmall,
                                                    ),
                                                    selected: sizeCubit.isSmall,
                                                    onSelected: (value) {
                                                      sizeCubit
                                                          .toggleSmallChoose();
                                                    },
                                                  ),
                                                  ChoiceChip(
                                                    label: Text(
                                                      "متوسط",
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .displaySmall,
                                                    ),
                                                    selected: sizeCubit.isMid,
                                                    onSelected: (value) {
                                                      sizeCubit
                                                          .toggleMidChoose();
                                                    },
                                                  ),
                                                  ChoiceChip(
                                                    label: Text(
                                                      "كبير",
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .displaySmall,
                                                    ),
                                                    selected: sizeCubit.isBig,
                                                    onSelected: (value) {
                                                      sizeCubit
                                                          .toggleBigChoose();
                                                    },
                                                  ),
                                                ],
                                              );
                                            },
                                          ),

                                          // BlocBuilder<SizeProdCubit, bool>(
                                          //     bloc: sizeCubit,
                                          //     builder: (context, state) {
                                          //       return Row(
                                          //         mainAxisAlignment:
                                          //             MainAxisAlignment
                                          //                 .spaceBetween,
                                          //         children: [
                                          //           Text(
                                          //             "الحجم : ",
                                          //             style: Theme.of(context)
                                          //                 .textTheme
                                          //                 .displayLarge,
                                          //           ),
                                          //           Row(
                                          //             mainAxisSize:
                                          //                 MainAxisSize.max,
                                          //             mainAxisAlignment:
                                          //                 MainAxisAlignment
                                          //                     .spaceAround,
                                          //             children: [
                                          //               InkWell(
                                          //                 onTap: () {
                                          //                   sizeCubit
                                          //                       .toggleSmallChoose();
                                          //                 },
                                          //                 child: Container(
                                          //                   padding:
                                          //                       const EdgeInsets
                                          //                           .symmetric(
                                          //                           horizontal: 12,
                                          //                           vertical: 6),
                                          //                   decoration: BoxDecoration(
                                          //                       color: sizeCubit.isSmall
                                          //                           ? darkPrimaryColor
                                          //                           : lightColor,
                                          //                       border: Border.all(
                                          //                           color:
                                          //                               darkPrimaryColor),
                                          //                       borderRadius:
                                          //                           BorderRadius
                                          //                               .circular(
                                          //                                   100)),
                                          //                   child: Text(
                                          //                     'صغير',
                                          //                     style: Theme.of(
                                          //                             context)
                                          //                         .textTheme
                                          //                         .displayMedium!
                                          //                         .copyWith(
                                          //                             fontWeight:
                                          //                                 FontWeight
                                          //                                     .w500),
                                          //                   ),
                                          //                 ),
                                          //               ),
                                          //               const SizedBox(
                                          //                 width: 10,
                                          //               ),
                                          //               InkWell(
                                          //                 onTap: () {
                                          //                   sizeCubit
                                          //                       .toggleMidChoose();
                                          //                 },
                                          //                 child: Container(
                                          //                   padding:
                                          //                       const EdgeInsets
                                          //                           .symmetric(
                                          //                           horizontal: 12,
                                          //                           vertical: 6),
                                          //                   decoration: BoxDecoration(
                                          //                       color: state
                                          //                           ? darkPrimaryColor
                                          //                           : lightColor,
                                          //                       border: Border.all(
                                          //                           color:
                                          //                               darkPrimaryColor),
                                          //                       borderRadius:
                                          //                           BorderRadius
                                          //                               .circular(
                                          //                                   100)),
                                          //                   child: Text(
                                          //                     "متوسط",
                                          //                     style: Theme.of(
                                          //                             context)
                                          //                         .textTheme
                                          //                         .displayMedium!
                                          //                         .copyWith(
                                          //                             fontWeight:
                                          //                                 FontWeight
                                          //                                     .w500),
                                          //                   ),
                                          //                 ),
                                          //               ),
                                          //               const SizedBox(
                                          //                 width: 10,
                                          //               ),
                                          //               InkWell(
                                          //                 onTap: () {
                                          //                   sizeCubit
                                          //                       .toggleBigChoose();
                                          //                 },
                                          //                 child: Container(
                                          //                   padding:
                                          //                       const EdgeInsets
                                          //                           .symmetric(
                                          //                           horizontal: 12,
                                          //                           vertical: 6),
                                          //                   decoration: BoxDecoration(
                                          //                       color: state
                                          //                           ? darkPrimaryColor
                                          //                           : lightColor,
                                          //                       border: Border.all(
                                          //                           color:
                                          //                               darkPrimaryColor),
                                          //                       borderRadius:
                                          //                           BorderRadius
                                          //                               .circular(
                                          //                                   100)),
                                          //                   child: Text(
                                          //                     "كبير",
                                          //                     style: Theme.of(
                                          //                             context)
                                          //                         .textTheme
                                          //                         .displayMedium!
                                          //                         .copyWith(
                                          //                             fontWeight:
                                          //                                 FontWeight
                                          //                                     .w500),
                                          //                   ),
                                          //                 ),
                                          //               ),
                                          //               const SizedBox(
                                          //                 width: 10,
                                          //               ),
                                          //             ],
                                          //           )
                                          //         ],
                                          //       );
                                          //     }),
                                          const SizedBox(
                                            height: 20,
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                                localization.currentLocale!
                                                            .languageCode ==
                                                        'ar'
                                                    ? AppLocale.ar['flavor']
                                                    : AppLocale.en['flavor'],
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displayLarge,
                                              ),
                                              Text(
                                                localization.currentLocale!
                                                            .languageCode ==
                                                        'ar'
                                                    ? state.prod.doc['flavor']
                                                        ['ar']
                                                    : state.prod.doc['flavor']
                                                        ['en']!,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displayMedium,
                                              ),
                                            ],
                                          ),
                                          const SizedBox(
                                            height: 60,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              BlocListener<CartCubit, CartState>(
                                listener: (context, state) {
                                  if (state is CartSuccess) {
                                    ShowSnakBar().MessageSnakBar(
                                      context: context,
                                      message: localization.currentLocale!
                                                  .languageCode ==
                                              'ar'
                                          ? 'تمت إضافة المنتج للسلة'
                                          : 'product was added to cart',
                                    );
                                  } else {}
                                },
                                child: Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: InkWell(
                                    onTap: () {
                                      context.read<CartCubit>().addToCart(
                                          CartModel(
                                                  id: state.prod.doc['_id']!,
                                                  name: localization
                                                              .currentLocale!
                                                              .languageCode ==
                                                          'ar'
                                                      ? state.prod.doc['name']
                                                          ['ar']!
                                                      : state.prod.doc['name']
                                                          ['en']!,
                                                  image:
                                                      state.prod.doc['image']!,
                                                  price: state.prod.doc['price']
                                                      ['en']!)
                                              .toJson());
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.all(8),
                                      width:
                                          MediaQuery.sizeOf(context).width / 2,
                                      height: 50,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                          color: primaryColor,
                                          borderRadius:
                                              BorderRadius.circular(18)),
                                      child: Center(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            Text(
                                              localization.currentLocale!
                                                          .languageCode ==
                                                      'ar'
                                                  ? AppLocale.ar['addToCart']
                                                  : AppLocale.en['addToCart'],
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayLarge!
                                                  .copyWith(
                                                    color: lightColor,
                                                  ),
                                            ),
                                            const Icon(
                                              Icons.shopping_cart_outlined,
                                              color: lightColor,
                                              size: 25,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                  top: 50,
                                  right: 20,
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.of(context).pop(true);
                                      Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => ProductsPage(
                                                nameOfCateg: widget.nameOfCateg,
                                                idOfCateg: widget.idOfCateg),
                                          ));
                                    },
                                    child: CircleAvatar(
                                      backgroundColor:
                                          lightColor.withOpacity(0.5),
                                      radius: 20,
                                      child: const Icon(Icons.arrow_back),
                                    ),
                                  )),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
        ),
      ),
    );
  }
}
