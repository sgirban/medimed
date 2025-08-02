import 'package:flutter/material.dart';

const backgroundColor = Color(0xFFEEF2FB);
const surfaceColor = Color(0xffF9FAFE);
const canvasColour = Color(0xffffffff);
const primaryColor = Color(0xFF2975D9);
const secondaryColour = Color(0xFF2B308B);
const tertiaryColour = Color(0xFF2975D9);
const darkOutline = Color(0xFF1F1F1F);
const lightOutline = Color(0xFF696E82);
const darkerOutline = Color(0xff283480);
final ThemeData themeData = ThemeData(
  brightness: Brightness.light,
  primaryColor: primaryColor,
  scaffoldBackgroundColor: surfaceColor,
  colorScheme: ColorScheme.fromSwatch().copyWith(
    primary: primaryColor,
    secondary: secondaryColour,
  ),
  appBarTheme: const AppBarTheme(
    color: primaryColor,
    iconTheme: IconThemeData(color: Colors.white),
    titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
  ),
);
