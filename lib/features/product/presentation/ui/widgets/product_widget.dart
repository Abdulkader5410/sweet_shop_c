import 'package:flutter/material.dart';
import 'package:sweet_shop_c/core/api/endpoints.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/main.dart';

class prodWidget extends StatelessWidget {
  final String image;
  final String name;

  const prodWidget(
      {super.key,
      required this.image,
      required this.name,
    });

  // String displayImage() {
  //   String originalImage = image;
  //   return originalImage.replaceAll("localhost",  EndPoints.deviceIp);
  // }

  @override
  Widget build(BuildContext context) {
    mediaQuery = MediaQuery.sizeOf(context);
    return SizedBox(
      height: mediaQuery.height / 2.7,
      child: Column(
        children: [
          ClipRRect(
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(
                    12,
                  ),
                  topRight: Radius.circular(12)),
              child: Image.network(
                width: mediaQuery.width / 1.2,
                height: mediaQuery.width / 1.6,
                // displayImage(),
                image,
                fit: BoxFit.fill,
              )),
          const SizedBox(
            height: 2,
          ),
          Container(
            width: mediaQuery.width / 1.1,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
                color: Brightness.dark == Theme.of(context).brightness
                    ? darkPrimaryColor
                    : lightPrimaryColor,
                borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12))),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(name, style: Theme.of(context).textTheme.displayMedium!),
                  // Text(
                  //   "$price \$",
                  //   style: Theme.of(context).textTheme.displayLarge!.copyWith(
                  //       fontWeight: FontWeight.w900, color: lightColor),
                  // ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
