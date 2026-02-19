import 'package:flutter/material.dart';
import 'package:kochi/theme/color_styles.dart';

ThemeData appTheme() {
  return ThemeData(
    useMaterial3: false,
    // primaryColor: ColorStyles.taraGreen,
    primarySwatch: Colors.blue,
    fontFamily: 'Noto Sans JP',
    textTheme: TextTheme(
      headlineMedium: TextStyle(
        fontSize: 28.0,
        fontWeight: FontWeight.w900,
        color: Colors.white,
      ),
      headlineSmall: TextStyle(
        fontSize: 26.0,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
      headlineLarge: TextStyle(
        fontSize: 24.0,
        fontWeight: FontWeight.w300,
        color: ColorStyles.betterBlack,
      ),
      titleMedium: TextStyle(
        fontSize: 20.0,
        fontWeight: FontWeight.w400,
        color: ColorStyles.betterBlack,
      ),
      bodyMedium: TextStyle(
        fontSize: 16.0,
        fontWeight: FontWeight.normal,
        color: ColorStyles.betterBlack,
      ),
      bodySmall: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w700,
        color: ColorStyles.betterBlack,
      ),
    ),
    // primaryIconTheme: IconThemeData(color: colors.w),
    iconTheme: IconThemeData(color: Color.fromRGBO(142, 164, 142, 1)),
    buttonTheme: ButtonThemeData(buttonColor: Colors.red),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorStyles.kochiBlue, // background (button) color
        foregroundColor: Colors.white, // foreground (text) color
        textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
      ),
    ),
  );
}
