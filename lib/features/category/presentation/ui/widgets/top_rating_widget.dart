import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:sweet_shop_c/core/api/endpoints.dart';
import 'package:sweet_shop_c/core/app_language/app_locale.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/main.dart';

const Duration _kDuration = Duration(milliseconds: 300);

class TopRatingWidget extends StatelessWidget {
  final String image;
  final String name;
  final String desc;
  final dynamic rating;
  final dynamic size;
  final bool isCon;
  final bool active;
  const TopRatingWidget({
    super.key,
    required this.image,
    required this.name,
    required this.desc,
    required this.rating,
    required this.isCon,
    required this.active,
    required this.size,
  });

  // String displayImage() {
  //   String originalImage = image;
  //   return originalImage.replaceAll("localhost", EndPoints.deviceIp);
  // }

  @override
  Widget build(BuildContext context) {
    mediaQuery = MediaQuery.sizeOf(context);

    // return SizedBox(
    //   height: 320,
    //   width: 250,
    //   child: Column(
    //     children: [
    //       SizedBox(
    //         height: 278,
    //         width: 250,
    //         child: Stack(
    //           children: [
    //             Positioned(
    //                 bottom: 0,
    //                 top: 0,
    //                 right: 0,
    //                 left: 0,
    //                 child: ClipRRect(
    //                     borderRadius: const BorderRadius.only(
    //                         topLeft: Radius.circular(20),
    //                         topRight: Radius.circular(20)),
    //                     child: Image.network(
    //                       displayImage(),
    //                       width: 80,
    //                       height: 80,
    //                       fit: BoxFit.fill,
    //                     ))),
    //             Positioned(
    //                 top: 10,
    //                 left: 10,
    //                 child: CircleAvatar(
    //                     radius: 15,
    //                     backgroundColor: lightColor.withOpacity(0.3),
    //                     child: const Icon(
    //                       Icons.favorite_border_rounded,
    //                       color: lightColor,
    //                       size: 20,
    //                     ))),
    //             Positioned(
    //                 bottom: 0,
    //                 left: 0,
    //                 right: 0,
    //                 child: SizedBox(
    //                   child: RatingBar.builder(
    //                     tapOnlyMode: true,
    //                     allowHalfRating: true,
    //                     updateOnDrag: false,
    //                     initialRating: double.parse("$rating"),
    //                     itemSize: 25,
    //                     itemBuilder: (context, index) => const Icon(
    //                       Icons.star_rate_rounded,
    //                       size: 20,
    //                       color: Colors.amber,
    //                     ),
    //                     onRatingUpdate: (double value) {},
    //                   ),
    //                 )),
    //           ],
    //         ),
    //       ),
    //       const SizedBox(
    //         height: 4,
    //       ),
    //       Container(
    //         height: 40,
    //         width: 250,
    //         // margin: const EdgeInsets.symmetric(horizontal: 30),
    //         // padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    //         decoration: BoxDecoration(
    //             color: Theme.of(context).brightness == Brightness.light
    //                 ? lightPrimaryColor
    //                 : darkPrimaryColor,
    //             borderRadius: const BorderRadius.only(
    //                 bottomLeft: Radius.circular(20),
    //                 bottomRight: Radius.circular(20))),
    //         child: Directionality(
    //           textDirection: localization.currentLocale!.languageCode == 'ar'
    //               ? TextDirection.rtl
    //               : TextDirection.ltr,
    //           child: Row(
    //             mainAxisAlignment: MainAxisAlignment.spaceAround,
    //             children: [
    //               Text(
    //                 name,
    //                 style: Theme.of(context).textTheme.displayMedium!,
    //               ),
    //             ],
    //           ),
    //         ),
    //       )
    //     ],
    //   ),
    // );

    return SizedBox(
      height: 350,
      width: mediaQuery.width,
      child: Stack(
        children: [
          AnimatedPadding(
            padding: EdgeInsets.only(
              top: 10 * (active ? 4 : 4.7),
              bottom: active ? 0 : 10,
            ),
            duration: _kDuration,
            child: Hero(
              tag: "OB$name",
              flightShuttleBuilder: (
                BuildContext flightContext,
                Animation<double> animation,
                HeroFlightDirection flightDirection,
                BuildContext fromHeroContext,
                BuildContext toHeroContext,
              ) {
                late Widget hero;
                if (flightDirection == HeroFlightDirection.push) {
                  hero = fromHeroContext.widget;
                } else {
                  hero = toHeroContext.widget;
                }
                return RotationTransition(
                  turns: Tween<double>(begin: 0, end: 1 / 4).animate(animation),
                  child: ScaleTransition(
                    scale: Tween<double>(begin: 1, end: 2.2).animate(animation),
                    child: hero,
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.light
                      ? lightPrimaryColor
                      : darkPrimaryColor,
                  borderRadius: BorderRadius.circular(10 * 2),
                ),
              ),
            ),
          ),
          AnimatedPadding(
            duration: _kDuration,
            padding: EdgeInsets.only(
                top: active ? 0 : 10 * 5, left: active ? 0 : 10 / 2),
            child: SizedBox(
              width: mediaQuery.width,
              height: 350,
              child: ListView(
                scrollDirection: Axis.vertical,
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    child: AnimatedContainer(
                      duration: _kDuration + const Duration(milliseconds: 500),
                      curve: Curves.easeOutBack,
                      transformAlignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..rotateZ(active ? 0 : pi / 2),
                      child: Hero(
                        tag: "plate$name",
                        flightShuttleBuilder: (
                          BuildContext flightContext,
                          Animation<double> animation,
                          HeroFlightDirection flightDirection,
                          BuildContext fromHeroContext,
                          BuildContext toHeroContext,
                        ) {
                          late Widget hero;
                          if (flightDirection == HeroFlightDirection.push) {
                            hero = fromHeroContext.widget;
                          } else {
                            hero = toHeroContext.widget;
                          }
                          return RotationTransition(
                            turns: Tween<double>(begin: 0, end: 1)
                                .animate(animation),
                            child: ScaleTransition(
                                scale: Tween<double>(begin: 1, end: 2)
                                    .animate(animation),
                                child: hero),
                          );
                        },
                        child: DecoratedBox(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(50),
                            child: Image.network(
                              // displayImage(),
                              image,
                              fit: BoxFit.cover,
                              height: 120,
                              width: 120,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AnimatedContainer(
                          duration: _kDuration,
                          height: !active ? 0 : 10,
                        ),
                        const SizedBox(height: 10 / 2),
                        Text(name,
                            style: Theme.of(context).textTheme.titleMedium!),
                        const SizedBox(height: 10 / 2),
                        AnimatedContainer(
                          duration: _kDuration,
                          height: !active ? 0 : 80,
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Text(desc,
                                    maxLines: 4,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayMedium!
                                        .copyWith(color: greyColor)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 10 / 4),
                        Row(
                          children: [1, 2, 3, 4, 5]
                              .map(
                                (rate11) => Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 5),
                                  child: Icon(
                                    Icons.star,
                                    color: rating >= rate11
                                        ? Colors.amber
                                        : greyColor,
                                    size: 18,
                                  ),
                                ),
                              )
                              .toList()
                              .animate(interval: 200.ms)
                              .scale(duration: 300.ms)
                              .fade(duration: 200.ms),
                        ),
                        const SizedBox(height: 10),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("${size[0]['weight']}",
                                style: Theme.of(context)
                                    .textTheme
                                    .displayMedium!
                                    .copyWith(fontWeight: FontWeight.w700)),
                            Row(
                              children: [
                                Text(" ${size[0]['price']} ",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall!
                                        .copyWith(fontWeight: FontWeight.w700)),
                                Text(AppLocale.get(AppLocale.syp),
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall!
                                        .copyWith(fontWeight: FontWeight.w700)),
                              ],
                            ),
                          ],
                        ),
                        if (active) ...[
                          const SizedBox(height: 10),
                        ]
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
