import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:sweet_shop_c/core/api/endpoints.dart';
import 'package:sweet_shop_c/core/app_theme/app_theme.dart';
import 'package:sweet_shop_c/core/network/network_info.dart';
import 'package:sweet_shop_c/features/profile/model/profile_response_model.dart';

class CategoryWidget extends StatelessWidget {
  final String image;
  final String name;
  final bool isCon;
  final bool isSelected;

  const CategoryWidget({
    super.key,
    required this.image,
    required this.name,
    required this.isCon,
    required this.isSelected,
  });

  // String displayImage() {
  //   String originalImage = image;
  //   return originalImage.replaceAll("localhost", EndPoints.deviceIp);
  // }

  @override
  Widget build(BuildContext context) {
    print("INTERNET FROM WIDGET >>>>> $image");

    return SizedBox(
      width: 110,
      height: 100,
      child: Column(
        children: [
          ClipRRect(
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: const Radius.circular(20)),
              child: Image.network(
                // displayImage(),
                image,
                width: 90,
                height: 80,
                fit: BoxFit.fill,
              )),
          const SizedBox(
            height: 2,
          ),
          Container(
            height: 30,
            margin: const EdgeInsets.symmetric(horizontal: 10),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
                color: isSelected
                    ? Theme.of(context).brightness == Brightness.dark
                        ? darkPrimaryColor
                        : lightPrimaryColor
                    : Colors.transparent,
                borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20))),
            child: Center(
              child: Text(
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                name,
                style: Theme.of(context).textTheme.displaySmall!.copyWith(
                      overflow: TextOverflow.ellipsis,
                    ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
