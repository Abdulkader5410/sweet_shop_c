import 'package:flutter/material.dart';

const Color lightPrimaryColor = Color(0xFFCBEEDE);
const Color primaryColor = Color(0xFF68D3A1);
const Color darkPrimaryColor = Color(0xFF18221D);
const Color darkColor = Color(0xFF0F1311);
const Color white = Color(0xFFFFFFFF);
const Color lightColor = Color(0xFFEBEBEB);
const Color greyColor = Color(0xFF919191);

enum MyThemes {
  light("Light"),
  dark("Dark");

  const MyThemes(this.name);
  final String? name;
}

final myThemeData = {
  // light theme

  MyThemes.light: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),

      //theme of button
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(300)),
        backgroundColor: primaryColor,
      )),
      primaryColor: primaryColor,

      //theme of text
      textTheme: const TextTheme(
          titleLarge: TextStyle(
              color: darkColor,
              fontSize: 30,
              fontWeight: FontWeight.w900,
              fontFamily: "vip"),
          titleMedium: TextStyle(
              color: darkColor,
              fontSize: 25,
              fontWeight: FontWeight.w800,
              fontFamily: "vip"),
          titleSmall: TextStyle(
              color: darkColor,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              fontFamily: "vip"),
          displayLarge: TextStyle(
              color: darkColor,
              fontSize: 18,
              fontWeight: FontWeight.w500,
              fontFamily: "vip"),
          displayMedium: TextStyle(
              color: darkColor,
              fontSize: 16,
              fontWeight: FontWeight.w300,
              fontFamily: "vip"),
          displaySmall: TextStyle(
              color: darkColor,
              fontSize: 12,
              fontWeight: FontWeight.w200,
              fontFamily: "vip")),

      //theme of appbar
      appBarTheme: const AppBarTheme(backgroundColor: white),
      brightness: Brightness.light,
      scaffoldBackgroundColor: white,

      //theme of icon
      iconTheme: const IconThemeData(color: primaryColor),
      navigationBarTheme: const NavigationBarThemeData(
        
        indicatorColor: primaryColor,
        shadowColor: darkColor,
        surfaceTintColor: primaryColor,
        backgroundColor: primaryColor,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        
        
          unselectedIconTheme: IconThemeData(
            
            fill: 1,
          ),
          unselectedItemColor: primaryColor,
          elevation: 2,
          backgroundColor: white),
      canvasColor: white,

      //theme of field
      inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: lightColor,
          errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red),
              borderRadius: BorderRadius.all(Radius.circular(12))),
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: lightColor),
              borderRadius: BorderRadius.all(Radius.circular(12))),
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: darkColor),
              borderRadius: BorderRadius.all(Radius.circular(12)))),
      dividerTheme: const DividerThemeData(color: greyColor, thickness: 1)),

  // dark theme

  MyThemes.dark: ThemeData(
    //theme of button
    elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(300)),
      backgroundColor: primaryColor,
    )),

    primaryColor: primaryColor,

    navigationBarTheme: const NavigationBarThemeData(
      elevation: 2,
      shadowColor: lightColor,
      surfaceTintColor: darkPrimaryColor,
      backgroundColor: darkPrimaryColor,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        elevation: 2, backgroundColor: darkPrimaryColor),
    canvasColor: darkColor,
    //theme of text
    textTheme: const TextTheme(
        titleLarge: TextStyle(
            color: lightColor,
            fontSize: 30,
            fontWeight: FontWeight.w900,
            fontFamily: "vip"),
        titleMedium: TextStyle(
            color: lightColor,
            fontSize: 25,
            fontWeight: FontWeight.w800,
            fontFamily: "vip"),
        titleSmall: TextStyle(
            color: lightColor,
            fontSize: 20,
            fontWeight: FontWeight.w700,
            fontFamily: "vip"),
        displayLarge: TextStyle(
            color: lightColor,
            fontSize: 18,
            fontWeight: FontWeight.w500,
            fontFamily: "vip"),
        displayMedium: TextStyle(
            color: lightColor,
            fontSize: 16,
            fontWeight: FontWeight.w300,
            fontFamily: "vip"),
        displaySmall: TextStyle(
            color: lightColor,
            fontSize: 12,
            fontWeight: FontWeight.w200,
            fontFamily: "vip")),

    //theme of appbar
    appBarTheme: const AppBarTheme(backgroundColor: darkColor),
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkColor,

    //theme of icon
    iconTheme: const IconThemeData(color: primaryColor),

    //theme of field
    inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: darkPrimaryColor,
        errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red),
            borderRadius: BorderRadius.all(Radius.circular(12))),
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: darkPrimaryColor),
            borderRadius: BorderRadius.all(Radius.circular(12))),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: lightColor),
            borderRadius: BorderRadius.all(Radius.circular(12)))),
    dividerTheme: const DividerThemeData(color: greyColor, thickness: 1),
  ),
};
