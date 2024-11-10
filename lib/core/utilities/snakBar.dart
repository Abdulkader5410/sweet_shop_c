// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sweet_shop_c/main.dart';

class ShowSnakBar {
  void MessageSnakBar({required BuildContext context, required message}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        elevation: 2,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        dismissDirection: DismissDirection.endToStart,
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.greenAccent,
        margin: const EdgeInsets.all(8),
        content: Directionality(
          textDirection: localization.currentLocale!.languageCode == 'ar'
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: Text(
            message,
            style: Theme.of(context).textTheme.displayMedium,
          ),
        )));
  }

  void ErrorSnakBar({required BuildContext context, required message}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        dismissDirection: DismissDirection.endToStart,
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.redAccent,
        margin: const EdgeInsets.all(8),
        content: Directionality(
          textDirection: localization.currentLocale!.languageCode == 'ar'
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: Text(
            message,
            style: Theme.of(context).textTheme.displayMedium,
          ),
        )));
  }
}
