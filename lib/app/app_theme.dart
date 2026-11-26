import 'package:flutter/material.dart';

const brandOrange = Color(0xFFDB3500);
const actionOrange = Color(0xFFFF581F);
const pagePink = Color(0xFFFCF5FC);
const resultGreen = Color(0xFFC5E6C8);
const resetGray = Color(0xFFA2A2A5);

final bodyHealthTheme = ThemeData(
  useMaterial3: true,
  fontFamily: 'Kanit',
  colorScheme: ColorScheme.fromSeed(
    seedColor: brandOrange,
    primary: brandOrange,
    surface: pagePink,
  ),
  scaffoldBackgroundColor: pagePink,
  appBarTheme: const AppBarTheme(
    centerTitle: true,
    backgroundColor: brandOrange,
    foregroundColor: Colors.white,
    titleTextStyle: TextStyle(
      fontFamily: 'Kanit',
      color: Colors.white,
      fontSize: 17,
      fontWeight: FontWeight.w500,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    isDense: true,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(3)),
  ),
);
