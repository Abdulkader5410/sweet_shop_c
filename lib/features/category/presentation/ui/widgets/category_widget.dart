import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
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

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      height: 120,
      child: Column(
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(20),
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
                    )),
          const SizedBox(
            height: 4,
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
                color: isSelected 
                ? Theme.of(context).brightness == Brightness.dark 
                  ? darkPrimaryColor
                  : primaryColor 
                : Colors.transparent,
                borderRadius: BorderRadius.circular(100)),
            child: Center(
              child: Text(
                textAlign: TextAlign.center,
                name,
                style: Theme.of(context).textTheme.displaySmall,
              ),
            ),
          )
        ],
      ),
    );
  }
}
