import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/main.dart';

class TopRatingWidget extends StatelessWidget {
  final String image;
  final String name;
  final dynamic rating;
  final dynamic price;
  final bool isCon;
  const TopRatingWidget(
      {super.key,
      required this.image,
      required this.name,
      required this.rating,
      required this.price,
      required this.isCon});

  @override
  Widget build(BuildContext context) {
    mediaQuery = MediaQuery.sizeOf(context);
    return SizedBox(
      height: 180,
      child: Column(
        children: [
          SizedBox(
            height: 160,
            child: Stack(
              children: [
                Positioned(
                    bottom: 0,
                    top: 0,
                    right: 0,
                    left: 0,
                    child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20)),
                        child: isCon
                            ? Image.network(
                                width: 80,
                                height: 80,
                                image,
                                fit: BoxFit.fill,
                              )
                            : Image.asset(
                                "assets/images/sw1.jpg",
                                width: 80,
                                height: 80,
                                fit: BoxFit.fill,
                              ))),
                Positioned(
                    top: 10,
                    left: 10,
                    child: CircleAvatar(
                        backgroundColor: lightColor.withOpacity(0.3),
                        child: const Icon(
                          Icons.favorite_border_rounded,
                          color: lightColor,
                        ))),
                Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: SizedBox(
                      child: RatingBar.builder(
                        allowHalfRating: true,
                        updateOnDrag: false,
                        initialRating: rating,
                        itemSize: 20,
                        itemBuilder: (context, index) => const Icon(
                          Icons.star_rate_rounded,
                          size: 15,
                          color: Colors.amber,
                        ),
                        onRatingUpdate: (value) {},
                      ),
                    )),
              ],
            ),
          ),
          const SizedBox(
            height: 2,
          ),
          Container(
            height: 40,
            // margin: const EdgeInsets.symmetric(horizontal: 30),
            // padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.light
                    ? lightPrimaryColor
                    : darkPrimaryColor,
                borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20))),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.displayMedium!,
                  ),
                  Text(
                    "$price \$",
                    style: Theme.of(context)
                        .textTheme
                        .displayMedium!
                        .copyWith(fontWeight: FontWeight.w900),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
