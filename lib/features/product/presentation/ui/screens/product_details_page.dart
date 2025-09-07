// import 'dart:developer';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
// import 'package:sweet_shop_c/core/app_language/app_locale.dart';
// import 'package:sweet_shop_c/core/utilities/snakBar.dart';
// import 'package:sweet_shop_c/features/cart/cart%20cubit/cart_cubit.dart';
// import 'package:sweet_shop_c/features/cart/model/cart_model.dart';
// import 'package:sweet_shop_c/features/product/presentation/bloc/prod%20bloc/prod_bloc.dart';
// import 'package:sweet_shop_c/features/product/presentation/bloc/prod%20bloc/prod_state.dart';
// import 'package:sweet_shop_c/features/product/presentation/cubit/prod_cubit.dart';
// import 'package:sweet_shop_c/features/product/presentation/rate/rate_cubit.dart';
// import 'package:sweet_shop_c/features/product/presentation/ui/screens/products_screen.dart';
// import 'package:sweet_shop_c/main.dart';

// class ProdDetailsPage extends StatefulWidget {
//   final String idProd;
//   final String nameOfCateg;
//   final String idOfCateg;

//   const ProdDetailsPage(
//       {super.key,
//       required this.idProd,
//       required this.idOfCateg,
//       required this.nameOfCateg});

//   @override
//   State<ProdDetailsPage> createState() => _ProdDetailsPageState();
// }

// class _ProdDetailsPageState extends State<ProdDetailsPage> {
//   SizeProdCubit sizeCubit = SizeProdCubit();

//   late bool isSmall, isMid, isBig;

//   late dynamic product;
//   dynamic selectedSiz;

//   // Future<int> _addToCart({
//   //   required String id,
//   //   required String name,
//   //   required String image,
//   //   required dynamic price,
//   //   required dynamic size,
//   // }) async {
//   //   return await DatabaseHelper.addCart(
//   //       CartModel(id: id, name: name, image: image, price: price, size: size)
//   //           .toJson());
//   // }

//   double rate = 0.0;
//   TextEditingController rateCon = TextEditingController();

//   Future<void> rateProduct(
//       {required BuildContext context,
//       required String name,
//       required var prodId}) async {
//     return await showModalBottomSheet(
//       context: context,
//       builder: (context) {
//         return Container(
//             decoration: BoxDecoration(
//                 color: Theme.of(context).brightness == Brightness.dark
//                     ? darkColor
//                     : lightColor,
//                 borderRadius: BorderRadius.circular(12)),
//             height: 250,
//             child: Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   Text(
//                     name,
//                     style: Theme.of(context).textTheme.displayLarge,
//                   ),
//                   const SizedBox(
//                     height: 25,
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 32),
//                     child: SizedBox(
//                         height: 80,
//                         child: TextFormField(
//                           controller: rateCon,
//                           autovalidateMode: AutovalidateMode.onUserInteraction,
//                           onSaved: (val) {},
//                           validator: (value) {
//                             if (value!.length < 3) {
//                               AppLocale.get(AppLocale.waringName);
//                             }
//                             return null;
//                           },
//                           style: Theme.of(context).textTheme.displayMedium,
//                           cursorColor: primaryColor,
//                           cursorHeight: 25,
//                           textAlignVertical: TextAlignVertical.center,
//                           decoration: InputDecoration(
//                               errorStyle: Theme.of(context)
//                                   .textTheme
//                                   .displaySmall!
//                                   .copyWith(color: Colors.red.shade700),
//                               hintText: "Enter your review",
//                               hintStyle: Theme.of(context)
//                                   .textTheme
//                                   .displayMedium!
//                                   .copyWith(color: greyColor),
//                               border: const OutlineInputBorder(),
//                               focusedBorder: const OutlineInputBorder(),
//                               enabledBorder: const OutlineInputBorder(),
//                               disabledBorder: const OutlineInputBorder()),
//                         )),
//                   ),
//                   SizedBox(
//                     child: RatingBar.builder(
//                       allowHalfRating: true,
//                       updateOnDrag: false,
//                       initialRating: double.parse("0"),
//                       itemSize: 25,
//                       itemBuilder: (context, index) => const Icon(
//                         Icons.star_rate_rounded,
//                         size: 20,
//                         color: Colors.amber,
//                       ),
//                       onRatingUpdate: (value) {
//                         setState(() {
//                           rate = value;
//                         });
//                       },
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 25,
//                   ),
//                   Container(
//                     decoration: BoxDecoration(
//                         color: primaryColor,
//                         borderRadius: BorderRadius.circular(12)),
//                     child: MaterialButton(
//                       onPressed: () {
//                         print("P >> << $prodId");

//                         context
//                             .read<RateCubit>()
//                             .rateProd(rate, rateCon.text, prodId);
//                       },
//                       child: Text(AppLocale.get(AppLocale.ok)),
//                     ),
//                   ),
//                   SizedBox(
//                     height: 10,
//                   ),
//                 ],
//               ),
//             ));
//       },
//     );
//   }

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//   }

//   @override
//   void dispose() {
//     // TODO: implement dispose
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     context.read<ProdBloc>()..add(GetProDetailsEvent(id: widget.idProd));

//     SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//         statusBarIconBrightness: Brightness.dark, statusBarColor: lightColor));

//     return Directionality(
//       textDirection: localization.currentLocale!.languageCode == 'ar'
//           ? TextDirection.rtl
//           : TextDirection.ltr,
//       child: SafeArea(
//         child: PopScope(
//           canPop: false,
//           child: Scaffold(
//             body: BlocBuilder<ProdBloc, ProdState>(
//               builder: (context, state) {
//                 if (state is LoadingProdState) {
//                   return const CircularProgressIndicator();
//                 } else if (state is LoadedOneProdState) {
//                   product = state.prod.doc;
//                   print("PRODUCT MODEL>>>>>>> ${product['model']}");
//                   log("state ${state.prod.doc}");
//                   return Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Flexible(
//                         child: Container(
//                           color:
//                               Theme.of(context).brightness == Brightness.light
//                                   ? primaryColor
//                                   : darkColor,
//                           width: MediaQuery.sizeOf(context).width,
//                           height: MediaQuery.sizeOf(context).height,
//                           child: Stack(
//                             children: [
//                               Positioned(
//                                 top: 0,
//                                 right: 0,
//                                 left: 0,
//                                 child: Container(
//                                     color: darkColor,
//                                     width: MediaQuery.sizeOf(context).width,
//                                     height: 350,
//                                     child:
//                                         Image.asset("assets/images/sw1.jpg")),
//                               ),
//                               Positioned(
//                                 bottom: 0,
//                                 top: 325,
//                                 left: 0,
//                                 right: 0,
//                                 child: Container(
//                                   decoration: BoxDecoration(
//                                       boxShadow: [
//                                         BoxShadow(
//                                           blurRadius: 10,
//                                           offset: const Offset(0, -0.1),
//                                           color: Theme.of(context).brightness ==
//                                                   Brightness.light
//                                               ? greyColor
//                                               : darkPrimaryColor,
//                                         )
//                                       ],
//                                       color: Theme.of(context).brightness ==
//                                               Brightness.light
//                                           ? lightPrimaryColor
//                                           : darkPrimaryColor,
//                                       borderRadius: const BorderRadius.only(
//                                           topLeft: Radius.circular(35),
//                                           topRight: Radius.circular(35))),
//                                   child: Padding(
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 24, vertical: 16),
//                                     child: SingleChildScrollView(
//                                       physics: const BouncingScrollPhysics(),
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.spaceAround,
//                                         children: [
//                                           const SizedBox(
//                                             height: 10,
//                                           ),
//                                           Text(
//                                             localization.currentLocale!
//                                                         .languageCode ==
//                                                     'ar'
//                                                 ? product['name']['ar']
//                                                 : product['name']['en'],
//                                             style: Theme.of(context)
//                                                 .textTheme
//                                                 .titleMedium,
//                                           ),
//                                           const SizedBox(
//                                             height: 20,
//                                           ),
//                                           Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.spaceBetween,
//                                             children: [
//                                               SizedBox(
//                                                 child: RatingBar.builder(
//                                                   ignoreGestures: true,
//                                                   allowHalfRating: true,
//                                                   initialRating: double.parse(
//                                                       "${product['ratingsAverage']!}"),
//                                                   itemSize: 20,
//                                                   itemBuilder:
//                                                       (context, index) =>
//                                                           const Icon(
//                                                     Icons.star,
//                                                     size: 15,
//                                                     color: Colors.amber,
//                                                   ),
//                                                   onRatingUpdate: (value) {},
//                                                 ),
//                                               ),
//                                               // Text(
//                                               //   "${state.prod.doc['price']['en']!} \$",
//                                               //   style: Theme.of(context)
//                                               //       .textTheme
//                                               //       .titleSmall,
//                                               // )
//                                             ],
//                                           ),
//                                           const SizedBox(
//                                             height: 20,
//                                           ),

//                                           Text(
//                                             "وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف المنتج وصف  لمنتج وصف المنتج ",
//                                             style: Theme.of(context)
//                                                 .textTheme
//                                                 .displayMedium,
//                                           ),

//                                           // ExpansionTile(
//                                           //   tilePadding: const EdgeInsets.all(0),
//                                           //   dense: false,
//                                           //   expandedAlignment: Alignment.center,
//                                           //   expansionAnimationStyle: AnimationStyle(
//                                           //       curve: Curves.bounceOut),
//                                           //   childrenPadding:
//                                           //       const EdgeInsets.only(left: 0),
//                                           //   backgroundColor: lightColor,
//                                           //   shape: LinearBorder.none,
//                                           //   iconColor: darkPrimaryColor,
//                                           //   collapsedShape: LinearBorder.none,
//                                           //   collapsedIconColor: primaryColor,
//                                           //   title: Text(
//                                           //     "Description of productDescription productDescription",
//                                           //     style: Theme.of(context)
//                                           //         .textTheme
//                                           //         .displayMedium,
//                                           //   ),
//                                           //   children: const [
//                                           //     Center(
//                                           //       child: Text(
//                                           //         "ion oDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of productDescription of product",
//                                           //       ),
//                                           //     )
//                                           //   ],
//                                           // ),
//                                           const SizedBox(
//                                             height: 40,
//                                           ),

//                                           BlocBuilder<SizeProdCubit,
//                                               Map<int, dynamic>>(
//                                             bloc: sizeCubit,
//                                             builder: (context, state) {
//                                               return Row(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment
//                                                         .spaceBetween,
//                                                 children: [
//                                                   Text(
//                                                     AppLocale.get(
//                                                         AppLocale.size),
//                                                     style: Theme.of(context)
//                                                         .textTheme
//                                                         .displayLarge,
//                                                   ),
//                                                   ...List.generate(
//                                                       product['size'].length,
//                                                       (index) {
//                                                     return ChoiceChip(
//                                                       selectedColor: Theme.of(
//                                                                       context)
//                                                                   .brightness ==
//                                                               Brightness.dark
//                                                           ? darkColor
//                                                           : lightColor,
//                                                       backgroundColor: Theme.of(
//                                                                       context)
//                                                                   .brightness ==
//                                                               Brightness.dark
//                                                           ? darkPrimaryColor
//                                                           : lightColor,
//                                                       label: Column(
//                                                         mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .spaceBetween,
//                                                         children: [
//                                                           Text(
//                                                             localization.currentLocale!
//                                                                         .languageCode ==
//                                                                     'ar'
//                                                                 ? product[
//                                                                         'size'][
//                                                                     index]['ar']
//                                                                 : product['size']
//                                                                         [index]
//                                                                     ['en'],
//                                                             style: Theme.of(
//                                                                     context)
//                                                                 .textTheme
//                                                                 .displaySmall,
//                                                           ),
//                                                           Text(
//                                                             "${product['size'][index]['price']} \$",
//                                                             style: Theme.of(
//                                                                     context)
//                                                                 .textTheme
//                                                                 .displayMedium!
//                                                                 .copyWith(
//                                                                     fontWeight:
//                                                                         FontWeight
//                                                                             .w500),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                       selected: context
//                                                           .watch<
//                                                               SizeProdCubit>()
//                                                           .state
//                                                           .keys
//                                                           .contains(index),
//                                                       onSelected: (value) {
//                                                         if (value) {
//                                                           context
//                                                               .read<
//                                                                   SizeProdCubit>()
//                                                               .setSelected(
//                                                                   index,
//                                                                   product['size']
//                                                                       [index]);
//                                                           selectedSiz = context
//                                                               .read<
//                                                                   SizeProdCubit>()
//                                                               .getItem(index);
//                                                         } else {
//                                                           context
//                                                               .read<
//                                                                   SizeProdCubit>()
//                                                               .setSelected(-1,
//                                                                   null); // Deselect if clicked again

//                                                           selectedSiz = null;
//                                                         }
//                                                       },
//                                                     );
//                                                   }),
//                                                   // ChoiceChip(
//                                                   //   label: Text(
//                                                   //     "متوسط",
//                                                   //     style: Theme.of(context)
//                                                   //         .textTheme
//                                                   //         .displaySmall,
//                                                   //   ),
//                                                   //   selected: sizeCubit.isMid,
//                                                   //   onSelected: (value) {
//                                                   //     sizeCubit
//                                                   //         .toggleMidChoose();
//                                                   //   },
//                                                   // ),
//                                                   // ChoiceChip(
//                                                   //   label: Text(
//                                                   //     "كبير",
//                                                   //     style: Theme.of(context)
//                                                   //         .textTheme
//                                                   //         .displaySmall,
//                                                   //   ),
//                                                   //   selected: sizeCubit.isBig,
//                                                   //   onSelected: (value) {
//                                                   //     sizeCubit
//                                                   //         .toggleBigChoose();
//                                                   //   },
//                                                   // ),
//                                                 ],
//                                               );
//                                             },
//                                           ),

// //                                           const SizedBox(
// //                                             height: 20,
// //                                           ),
//                                           Row(
//                                             children: [
//                                               Text(
//                                                 AppLocale.get(AppLocale.flavor),
//                                                 style: Theme.of(context)
//                                                     .textTheme
//                                                     .displayLarge,
//                                               ),
//                                               const SizedBox(
//                                                 width: 50,
//                                               ),
//                                               Text(
//                                                 localization.currentLocale!
//                                                             .languageCode ==
//                                                         'ar'
//                                                     ? product['flavor']['ar']
//                                                     : product['flavor']['en']!,
//                                                 style: Theme.of(context)
//                                                     .textTheme
//                                                     .displayMedium,
//                                               ),
//                                             ],
//                                           ),
//                                           const SizedBox(
//                                             height: 60,
//                                           ),
//       ],
//     ),
//   ),
// ),
//                                 ),
//                               ),
// BlocListener<CartCubit, CartState>(
//   listener: (context, state) {
//     if (state is CartSuccess) {
//       ShowSnakBar().MessageSnakBar(
//           context: context,
//           message: AppLocale.get(
//               AppLocale.addedToCart));
//     } else if (state is CartFailure) {
//       ShowSnakBar().ErrorSnakBar(
//           context: context,
//           message: state.errMsg);
//     }
//   },
//   child: Positioned(
//     bottom: 0,
//     right: localization
//                 .currentLocale!.languageCode ==
//             'ar'
//         ? 0
//         : null,
//     left: localization
//                 .currentLocale!.languageCode ==
//             'ar'
//         ? null
//         : 0,
//     child: InkWell(
//       onTap: () {
//         if (selectedSiz != null) {
//           context
//               .read<CartCubit>()
//               .addToCart(CartModel(
//                 usderId: sharedPreferences
//                     .getString("currentUser")!,
//                 id: product['_id']!,
//                 name: localization.currentLocale!
//                             .languageCode ==
//                         'ar'
//                     ? product['name']['ar']!
//                     : product['name']['en']!,
//                 image: product['image']!,
//                 price: selectedSiz['price'],
//                 size: localization.currentLocale!
//                             .languageCode ==
//                         'ar'
//                     ? selectedSiz['ar']
//                     : selectedSiz['en'],
//               ).toJson());
//         } else {
//           ShowSnakBar().ErrorSnakBar(
//               context: context,
//               message: AppLocale.get(
//                   AppLocale.notAddedToCart));
//         }
//       },
//       child: Container(
//         margin: const EdgeInsets.all(8),
//         width:
//             MediaQuery.sizeOf(context).width / 2,
//         height: 50,
//         padding: const EdgeInsets.symmetric(
//             horizontal: 12, vertical: 6),
//         decoration: BoxDecoration(
//             color: primaryColor,
//             borderRadius:
//                 BorderRadius.circular(18)),
//         child: Center(
//           child: Row(
//             mainAxisAlignment:
//                 MainAxisAlignment.spaceAround,
//             children: [
//               Text(
//                 AppLocale.get(
//                     AppLocale.addToCart),
//                 style: Theme.of(context)
//                     .textTheme
//                     .displayLarge!
//                     .copyWith(
//                       color: Theme.of(context)
//                                   .brightness ==
//                               Brightness.dark
//                           ? darkPrimaryColor
//                           : lightColor,
//                     ),
//               ),
//               Icon(
//                 Icons.shopping_cart_outlined,
//                 color: Theme.of(context)
//                             .brightness ==
//                         Brightness.dark
//                     ? darkPrimaryColor
//                     : lightColor,
//                 size: 25,
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   ),
// ),

// Positioned(
//     top: 30,
//     right: localization
//                 .currentLocale!.languageCode ==
//             'ar'
//         ? 10
//         : null,
//     left: localization
//                 .currentLocale!.languageCode ==
//             'ar'
//         ? null
//         : 10,
//     child: GestureDetector(
//       onTap: () {
//         Navigator.of(context).pop(true);
//         Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => ProductsPage(
//                   nameOfCateg: widget.nameOfCateg,
//                   idOfCateg: widget.idOfCateg),
//             ));
//       },
//       child: CircleAvatar(
//         backgroundColor: Theme.of(context)
//                     .brightness ==
//                 Brightness.dark
//             ? darkPrimaryColor.withOpacity(0.5)
//             : lightColor.withOpacity(0.5),
//         radius: 20,
//         child: const Icon(Icons.arrow_back),
//       ),
//     )),
//             Positioned(
//                 top: 30,
//                 left: localization
//                             .currentLocale!.languageCode ==
//                         'ar'
//                     ? 10
//                     : null,
//                 right: localization
//                             .currentLocale!.languageCode ==
//                         'ar'
//                     ? null
//                     : 10,
//                 child: GestureDetector(
//                   onTap: () {
//                     rateProduct(
//                         context: context,
//                         name: localization.currentLocale!
//                                     .languageCode ==
//                                 'ar'
//                             ? product['name']['ar']
//                             : product['name']['en']!,
//                         prodId: widget.idProd);
//                   },
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 12, vertical: 6),
//                     decoration: BoxDecoration(
//                         color: Theme.of(context).brightness ==
//                                 Brightness.dark
//                             ? darkPrimaryColor
//                                 .withOpacity(0.5)
//                             : lightColor.withOpacity(0.5),
//                         borderRadius:
//                             BorderRadius.circular(12)),
//                     child: Row(
//                       children: [
//                         Text(
//                           AppLocale.get(
//                               AppLocale.rateProduct),
//                           style: Theme.of(context)
//                               .textTheme
//                               .displaySmall,
//                         ),
//                         Icon(
//                             localization.currentLocale!
//                                         .languageCode ==
//                                     'ar'
//                                 ? Icons.turn_left_rounded
//                                 : Icons.turn_right_rounded,
//                             color: Theme.of(context)
//                                         .brightness ==
//                                     Brightness.dark
//                                 ? lightColor.withOpacity(0.5)
//                                 : darkPrimaryColor
//                                     .withOpacity(0.5)),
//                       ],
//                     ),
//                   ),
//                 )),
//           ],
//         ),
//       ),
//     ),
//   ],
// );
//                 } else {
//                   return const SizedBox.shrink();
//                 }
//               },
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:sweet_shop_c/core/api/endpoints.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/database/db.dart';
import 'package:sweet_shop_c/core/utilities/snakBar.dart';
import 'package:sweet_shop_c/features/cart/cart%20cubit/cart_cubit.dart';
import 'package:sweet_shop_c/features/cart/model/cart_model.dart';
import 'package:sweet_shop_c/features/cart/pages/cart_page.dart';
import 'package:sweet_shop_c/features/product/presentation/bloc/prod%20bloc/prod_bloc.dart';
import 'package:sweet_shop_c/features/product/presentation/bloc/prod%20bloc/prod_state.dart';
import 'package:sweet_shop_c/features/product/presentation/cubit/prod_cubit.dart';
import 'package:sweet_shop_c/features/product/presentation/rate/rate_cubit.dart';
import 'package:sweet_shop_c/main.dart';

class DetailsPage extends StatefulWidget {
  final String idProd;
  final String idOfCateg;
  final String image;
  final dynamic rating;

  final Animation<double> introAnimation;
  const DetailsPage({
    super.key,
    required this.introAnimation,
    required this.idOfCateg,
    required this.idProd,
    required this.rating,
    required this.image,
  });

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage>
    with TickerProviderStateMixin {
  //
  late final AnimationController _showPageController;
  late final AnimationController _rotateAnimation;
  //

  // String displayImage() {
  //   String originalImage = widget.image;
  //   return originalImage.replaceAll("localhost",  EndPoints.deviceIp);
  // }

  @override
  void initState() {
    super.initState();
    _showPageController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    //
    _rotateAnimation = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    );

    widget.introAnimation.addStatusListener(
      (status) {
        if (status == AnimationStatus.completed) {
          _showPageController.forward();
          _rotateAnimation.repeat();
        }
      },
    );
  }

  @override
  void dispose() {
    _rotateAnimation.dispose();
    _showPageController.dispose();
    super.dispose();
  }

  SizeProdCubit sizeCubit = SizeProdCubit();

  late bool isSmall, isMid, isBig;

  late dynamic product;
  dynamic selectedSiz;

  // Future<int> _addToCart({
  //   required String id,
  //   required String name,
  //   required String image,
  //   required dynamic price,
  //   required dynamic size,
  // }) async {
  //   return await DatabaseHelper.addCart(
  //       CartModel(id: id, name: name, image: image, price: price, size: size, usderId: '')
  //           .toJson());
  // }

  double rate = 0.0;
  TextEditingController rateCon = TextEditingController();

  Future<void> rateProduct(
      {required BuildContext context,
      required String name,
      required var prodId}) async {
    return await showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
            decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark
                    ? darkPrimaryColor
                    : lightColor,
                borderRadius: BorderRadius.circular(12)),
            height: 250,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    name,
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                  const SizedBox(
                    height: 25,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: SizedBox(
                        height: 80,
                        child: TextFormField(
                          controller: rateCon,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          onSaved: (val) {},
                          validator: (value) {
                            if (value!.length < 3) {
                              AppLocale.get(AppLocale.waringName);
                            }
                            return null;
                          },
                          style: Theme.of(context).textTheme.displayMedium,
                          cursorColor: primaryColor,
                          cursorHeight: 25,
                          textAlignVertical: TextAlignVertical.center,
                          decoration: InputDecoration(
                            errorStyle: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(color: Colors.red.shade700),
                            hintText: "Enter your review",
                            hintStyle: Theme.of(context)
                                .textTheme
                                .displayMedium!
                                .copyWith(color: greyColor),
                          ),
                        )),
                  ),
                  SizedBox(
                    child: RatingBar.builder(
                      allowHalfRating: true,
                      updateOnDrag: false,
                      initialRating: double.parse("0"),
                      itemSize: 25,
                      itemBuilder: (context, index) => const Icon(
                        Icons.star_rate_rounded,
                        size: 20,
                        color: Colors.amber,
                      ),
                      onRatingUpdate: (value) {
                        setState(() {
                          rate = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 25,
                  ),
                  Container(
                    decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(12)),
                    child: MaterialButton(
                      onPressed: () {
                        print("P >> << $prodId");

                        context
                            .read<RateCubit>()
                            .rateProd(rate, rateCon.text, prodId);
                      },
                      child: Text(AppLocale.get(AppLocale.ok),
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(color: lightColor)),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                ],
              ),
            ));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    context.read<ProdBloc>().add(GetProDetailsEvent(id: widget.idProd));

    return Directionality(
      textDirection: localization.currentLocale!.languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: BlocBuilder<ProdBloc, ProdState>(
        builder: (context, state) {
          if (state is LoadingProdState) {
            return const Scaffold(
                body: Center(child: CircularProgressIndicator()));
          } else if (state is LoadedOneProdState) {
            product = state.prod.doc;
            return Scaffold(
              extendBodyBehindAppBar: true,
              extendBody: true,
              appBar: AppBar(
                elevation: 0,
                backgroundColor: Colors.transparent,
                leading: FadeTransition(
                  opacity: _showPageController,
                  child: SlideTransition(
                    position: Tween<Offset>(
                            begin: const Offset(1, 0), end: Offset.zero)
                        .animate(
                      CurvedAnimation(
                        parent: _showPageController,
                        curve: const Interval(0, .5, curve: Curves.easeOut),
                      ),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () {
                        _showPageController
                            .reverse()
                            .then((value) => Navigator.of(context).pop());
                      },
                    ),
                  ),
                ),
                actions: [
                  GestureDetector(
                    onTap: () {
                      rateProduct(
                          context: context,
                          name: localization.currentLocale!.languageCode == 'ar'
                              ? product['name']['ar']
                              : product['name']['en']!,
                          prodId: widget.idProd);
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 12),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? primaryColor.withOpacity(0.2)
                              : primaryColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12)),
                      child: Row(
                        children: [
                          Text(
                            AppLocale.get(AppLocale.rateProduct),
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                          Icon(
                              localization.currentLocale!.languageCode == 'ar'
                                  ? Icons.turn_left_rounded
                                  : Icons.turn_right_rounded,
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? lightColor.withOpacity(0.5)
                                  : darkPrimaryColor.withOpacity(0.5)),
                        ],
                      ),
                    ),
                  )
                ],
              ),
              body: SizedBox(
                height: mediaQuery.height,
                child: Stack(
                  children: [
                    Hero(
                      tag: "OB${widget.idProd}",
                      child: Container(
                        transform: Matrix4.identity()..scale(1.15),
                        transformAlignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Brightness.dark == Theme.of(context).brightness
                              ? darkColor
                              : lightColor,
                          borderRadius: BorderRadius.circular(10 * 2),
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Stack(
                            children: [
                              // ..._sideImage(),
                              Align(
                                alignment: Alignment.center,
                                child: Hero(
                                  tag: "plate${widget.idProd}",
                                  child: Container(
                                    transform: Matrix4.identity()..scale(2.0),
                                    transformAlignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Brightness.dark ==
                                              Theme.of(context).brightness
                                          ? darkPrimaryColor
                                          : lightColor,
                                    ),
                                    child: AnimatedBuilder(
                                      animation: _rotateAnimation,
                                      builder: (context, child) {
                                        return Transform.rotate(
                                          angle: Tween<double>(
                                                  begin: 0, end: 2 * pi)
                                              .animate(_rotateAnimation)
                                              .value,
                                          child: child,
                                        );
                                      },
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(50),
                                        child: Image.network(
                                          // displayImage(),
                                          widget.image,
                                          fit: BoxFit.cover,
                                          height: 100,
                                          width: 100,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 4,
                          child: AnimatedBuilder(
                            animation: _showPageController,
                            builder: (context, child) {
                              return SlideTransition(
                                  position: Tween<Offset>(
                                          begin: const Offset(0, 1),
                                          end: Offset.zero)
                                      .animate(_showPageController),
                                  child: child);
                            },
                            child: Container(
                              height: mediaQuery.height,
                              decoration: BoxDecoration(
                                color: Brightness.dark ==
                                        Theme.of(context).brightness
                                    ? darkPrimaryColor
                                    : lightPrimaryColor,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(.2),
                                    blurRadius: 10,
                                    offset: const Offset(
                                        0, -2), // chaxnges position of shadow
                                  ),
                                ],
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(36),
                                  topRight: Radius.circular(36),
                                ),
                              ),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  SingleChildScrollView(
                                    padding: const EdgeInsets.all(10 * 2)
                                        .copyWith(bottom: 25),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        const SizedBox(height: 20),
                                        Text(AppLocale.get(AppLocale.name),
                                            style: Theme.of(context)
                                                .textTheme
                                                .displayMedium!),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                                localization.currentLocale!
                                                            .languageCode ==
                                                        'ar'
                                                    ? product['name']['ar']
                                                    : product['name']['en']!,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleLarge!),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 4),
                                                  child: SizedBox(
                                                      width: 125,
                                                      child: RatingBar.builder(
                                                        allowHalfRating: true,
                                                        updateOnDrag: false,
                                                        initialRating: double.parse(
                                                            "${widget.rating}"),
                                                        itemSize: 25,
                                                        itemBuilder:
                                                            (context, index) {
                                                          return const Icon(
                                                            Icons
                                                                .star_rate_rounded,
                                                            size: 18,
                                                            color: Colors.amber,
                                                          );
                                                        },
                                                        onRatingUpdate:
                                                            (value) {},
                                                      )),
                                                ),
                                                Text("${widget.rating}",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .titleMedium!),
                                              ],
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 35,
                                        ),
                                        Text(
                                            AppLocale.get(
                                                AppLocale.description),
                                            style: Theme.of(context)
                                                .textTheme
                                                .displayMedium!),
                                        Text(
                                            localization.currentLocale!
                                                        .languageCode ==
                                                    'ar'
                                                ? product['description']['ar']
                                                : product['description']['en']!,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall!),
                                        SizedBox(
                                          height: 15,
                                        ),
                                        BlocBuilder<SizeProdCubit,
                                            Map<int, dynamic>>(
                                          bloc: sizeCubit,
                                          builder: (context, state) {
                                            return Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  AppLocale.get(AppLocale.size),
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .displayMedium,
                                                ),
                                                ...List.generate(
                                                    product['size'].length,
                                                    (index) {
                                                  return ChoiceChip(
                                                    color:
                                                        MaterialStatePropertyAll(
                                                      Theme.of(context)
                                                                  .brightness ==
                                                              Brightness.dark
                                                          ? darkPrimaryColor
                                                          : lightColor,
                                                    ),
                                                    selectedColor: Theme.of(
                                                                    context)
                                                                .brightness ==
                                                            Brightness.dark
                                                        ? darkPrimaryColor
                                                        : lightColor,
                                                    backgroundColor: Theme.of(
                                                                    context)
                                                                .brightness ==
                                                            Brightness.dark
                                                        ? darkPrimaryColor
                                                        : lightColor,
                                                    label: Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          product['size'][index]
                                                              ['weight'],
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .displaySmall,
                                                        ),
                                                        Text(
                                                          localization.currentLocale!
                                                                      .languageCode ==
                                                                  'ar'
                                                              ? "${product['size'][index]['price']} ل.س"
                                                              : "${product['size'][index]['price']} SYP",
                                                          style: Theme.of(
                                                                  context)
                                                              .textTheme
                                                              .displaySmall!
                                                              .copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500),
                                                        ),
                                                      ],
                                                    ),
                                                    selected: context
                                                        .watch<SizeProdCubit>()
                                                        .state
                                                        .keys
                                                        .contains(index),
                                                    onSelected: (value) {
                                                      if (value) {
                                                        context
                                                            .read<
                                                                SizeProdCubit>()
                                                            .setSelected(
                                                                index,
                                                                product['size']
                                                                    [index]);
                                                        selectedSiz = context
                                                            .read<
                                                                SizeProdCubit>()
                                                            .getItem(index);
                                                      } else {
                                                        context
                                                            .read<
                                                                SizeProdCubit>()
                                                            .setSelected(-1,
                                                                null); // Deselect if clicked again

                                                        selectedSiz = null;
                                                      }
                                                    },
                                                  );
                                                }),
                                                // ChoiceChip(
                                                //   label: Text(
                                                //     "متوسط",
                                                //     style: Theme.of(context)
                                                //         .textTheme
                                                //         .displaySmall,
                                                //   ),
                                                //   selected: sizeCubit.isMid,
                                                //   onSelected: (value) {
                                                //     sizeCubit
                                                //         .toggleMidChoose();
                                                //   },
                                                // ),
                                                // ChoiceChip(
                                                //   label: Text(
                                                //     "كبير",
                                                //     style: Theme.of(context)
                                                //         .textTheme
                                                //         .displaySmall,
                                                //   ),
                                                //   selected: sizeCubit.isBig,
                                                //   onSelected: (value) {
                                                //     sizeCubit
                                                //         .toggleBigChoose();
                                                //   },
                                                // ),
                                              ],
                                            );
                                          },
                                        ),
                                        const SizedBox(
                                          height: 30,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              AppLocale.get(AppLocale.flavor),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayMedium,
                                            ),
                                            const SizedBox(
                                              width: 50,
                                            ),
                                            Text(
                                              localization.currentLocale!
                                                          .languageCode ==
                                                      'ar'
                                                  ? product['flavor']['ar']
                                                  : product['flavor']['en']!,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleSmall,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 25,
                                        ),
                                        BlocListener<CartCubit, CartState>(
                                          listener: (context, state) {
                                            if (state is CartSuccess) {
                                              ShowSnakBar().PayedSnakbar(
                                                  context: context,
                                                  message2: "الذهاب للسلة",
                                                  message1: AppLocale.get(
                                                      AppLocale.addedToCart),
                                                  onPress: () {
                                                    Navigator.pushReplacement(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (context) =>
                                                                CartPage()));
                                                  });
                                            } else if (state is CartFailure) {
                                              ShowSnakBar().ErrorSnakBar(
                                                  context: context,
                                                  message:
                                                      "تم إضافة المنتج سابقا");
                                            }
                                          },
                                          child: InkWell(
                                            onTap: () {
                                              if (selectedSiz != null) {
                                                context
                                                    .read<CartCubit>()
                                                    .addToCart(CartModel(
                                                      usderId: sharedPreferences
                                                          .getString(
                                                              "currentUser")!,
                                                      id: product['_id']!,
                                                      name: localization
                                                                  .currentLocale!
                                                                  .languageCode ==
                                                              'ar'
                                                          ? product['name']
                                                              ['ar']!
                                                          : product['name']
                                                              ['en']!,
                                                      image: product['image']!,
                                                      price:
                                                          selectedSiz['price'],
                                                      size:
                                                          selectedSiz['weight'],
                                                    ).toJson());
                                              } else {
                                                ShowSnakBar().ErrorSnakBar(
                                                    context: context,
                                                    message: AppLocale.get(
                                                        AppLocale
                                                            .notAddedToCart));
                                              }
                                            },
                                            child: Container(
                                              margin: const EdgeInsets.all(8),
                                              width: MediaQuery.sizeOf(context)
                                                      .width /
                                                  2,
                                              height: 50,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 6),
                                              decoration: BoxDecoration(
                                                  color: primaryColor,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          18)),
                                              child: Center(
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceAround,
                                                  children: [
                                                    Text(
                                                      AppLocale.get(
                                                          AppLocale.addToCart),
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .displayLarge!,
                                                    ),
                                                    Icon(
                                                      Icons
                                                          .shopping_cart_outlined,
                                                      color: Theme.of(context)
                                                                  .brightness ==
                                                              Brightness.dark
                                                          ? lightColor
                                                          : darkPrimaryColor,
                                                      size: 25,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Scaffold(body: Center(child: const SizedBox.shrink()));
          }
        },
      ),
    );
  }
}
