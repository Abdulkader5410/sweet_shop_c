import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';

class TopRatingProdWidget extends StatelessWidget {
  final String image;
  final String name;
  final bool isCon;

  const TopRatingProdWidget(
      {super.key,
      required this.image,
      required this.name,
      required this.isCon});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: darkPrimaryColor,
          border: Border.all(color: primaryColor),
          borderRadius: const BorderRadius.only(
              bottomLeft: const Radius.circular(20),
              bottomRight: Radius.circular(20))),
      width: 120,
      height: 180,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
              bottom: 55,
              top: 0,
              right: 50,
              left: 50,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                    bottomLeft: const Radius.circular(20),
                    bottomRight: Radius.circular(20)),
                child: Image.asset(
                  "assets/images/sw1.jpg",
                  width: 120,
                  height: 120,
                ),
              )),
          const Positioned(
              top: 10, left: 10, child: Icon(Icons.favorite_border_rounded)),
          Positioned(
              bottom: 30,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    child: RatingBar.builder(
                      itemSize: 20,
                      itemBuilder: (context, index) => const Icon(
                        Icons.star_border_rounded,
                        size: 15,
                      ),
                      onRatingUpdate: (value) {},
                    ),
                  ),
                  Text(
                    "4.75",
                    style: Theme.of(context).textTheme.displaySmall,
                  )
                ],
              )),
          Positioned(
              bottom: 5,
              child: Text(
                "Name of product",
                style: Theme.of(context).textTheme.displaySmall,
              )),
        ],
      ),
    );
  }
}
