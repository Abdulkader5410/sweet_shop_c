import 'package:flutter/material.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/main.dart';

class prodWidget extends StatelessWidget {
  final String image;
  final String name;
  final dynamic price;
  final bool isCon;

  const prodWidget(
      {super.key,
      required this.image,
      required this.name,
      required this.price,
      required this.isCon});

  @override
  Widget build(BuildContext context) {
    mediaQuery = MediaQuery.sizeOf(context);
    return SizedBox(
      width: mediaQuery.width / 1.2,
      height: mediaQuery.height / 2.7,
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(
                  20,
                ),
                topRight: Radius.circular(20)),
            child: isCon
                ? Image.network(
                    width: mediaQuery.width / 1.2,
                    height: mediaQuery.width / 1.6,
                    image,
                    fit: BoxFit.fill,
                  )
                : Image.asset(
                    "assets/images/sw1.jpg",
                    width: mediaQuery.width / 1.2,
                    height: mediaQuery.width / 1.6,
                    fit: BoxFit.fill,
                  ),
          ),
          const SizedBox(
            height: 2,
          ),
          Container(
            width: mediaQuery.width,
            margin: const EdgeInsets.symmetric(horizontal: 30),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: const BoxDecoration(
                color: darkPrimaryColor,
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20))),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    name,
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall!
                        .copyWith(color: lightColor),
                  ),
                  Text(
                    "$price \$",
                    style: Theme.of(context).textTheme.displayLarge!.copyWith(
                        fontWeight: FontWeight.w900, color: lightColor),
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
