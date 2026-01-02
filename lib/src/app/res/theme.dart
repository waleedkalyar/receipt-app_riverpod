import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colors.dart';

final appLightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  primaryColor: appWhite,
  scaffoldBackgroundColor: appBackground,
  cardColor: appWhite,
  canvasColor: appWhite,
  indicatorColor: appBlack,
  hintColor: appGray,
  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: appBlack,
  ),
  textTheme: TextTheme(
    displayLarge: GoogleFonts.poppins(
        fontSize: 57, fontWeight: FontWeight.w400, color: appBlack),
    displayMedium: GoogleFonts.poppins(
        fontSize: 45, fontWeight: FontWeight.w400, color: appBlack),
    displaySmall: GoogleFonts.poppins(
        fontSize: 36, fontWeight: FontWeight.w400, color: appBlack),
    headlineLarge: GoogleFonts.poppins(
        fontSize: 32, fontWeight: FontWeight.w700, color: appBlack),
    headlineMedium: GoogleFonts.poppins(
        fontSize: 28, fontWeight: FontWeight.w600, color: appBlack),
    headlineSmall: GoogleFonts.poppins(
        fontSize: 24, fontWeight: FontWeight.w600, color: appBlack),
    titleLarge: GoogleFonts.poppins(
        fontSize: 22, fontWeight: FontWeight.w600, color: appBlack),
    titleMedium: GoogleFonts.poppins(
        fontSize: 16, fontWeight: FontWeight.w500, color: appBlack),
    titleSmall: GoogleFonts.poppins(
        fontSize: 14, fontWeight: FontWeight.w500, color: appBlack),
    bodyLarge: GoogleFonts.poppins(
        fontSize: 16, fontWeight: FontWeight.w400, color: appBlack),
    bodyMedium: GoogleFonts.poppins(
        fontSize: 14, fontWeight: FontWeight.w400, color: appBlack),
    bodySmall: GoogleFonts.poppins(
        fontSize: 12, fontWeight: FontWeight.w400, color: appBlack),
    labelLarge: GoogleFonts.poppins(
        fontSize: 14, fontWeight: FontWeight.w500, color: appBlack),
    labelMedium: GoogleFonts.poppins(
        fontSize: 12, fontWeight: FontWeight.w500, color: appBlack),
    labelSmall: GoogleFonts.poppins(
        fontSize: 11, fontWeight: FontWeight.w500, color: appBlack),
  ),
  buttonTheme: const ButtonThemeData(
    textTheme: ButtonTextTheme.primary,
    buttonColor: appGray,
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8))),
    disabledColor: appGray,
  ),
);


final appDarkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  primaryColor: appBlack,
  scaffoldBackgroundColor: appBlack,
  cardColor: appGray,
  canvasColor: appWhite,
  indicatorColor: appWhite,
  hintColor: appGray,


  colorScheme: ColorScheme.fromSeed(
    seedColor: appBlue, // any primary seed
    brightness: Brightness.light,
    surface: appWhite,           // not always picked by Card
  ),


  // cardTheme: CardTheme(
  //   color: appWhite,           // <-- This sets the card color
  //   elevation: 2,
  //   shape: RoundedRectangleBorder(
  //     borderRadius: BorderRadius.circular(8),
  //   ),
  // ),


  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: appWhite,
  ),
  textTheme: TextTheme(
    displayLarge: GoogleFonts.poppins(
        fontSize: 57, fontWeight: FontWeight.w400, color: appWhite),
    displayMedium: GoogleFonts.poppins(
        fontSize: 45, fontWeight: FontWeight.w400, color: appWhite),
    displaySmall: GoogleFonts.poppins(
        fontSize: 36, fontWeight: FontWeight.w400, color: appWhite),
    headlineLarge: GoogleFonts.poppins(
        fontSize: 32, fontWeight: FontWeight.w700, color: appWhite),
    headlineMedium: GoogleFonts.poppins(
        fontSize: 28, fontWeight: FontWeight.w600, color: appWhite),
    headlineSmall: GoogleFonts.poppins(
        fontSize: 24, fontWeight: FontWeight.w600, color: appWhite),
    titleLarge: GoogleFonts.poppins(
        fontSize: 22, fontWeight: FontWeight.w600, color: appWhite),
    titleMedium: GoogleFonts.poppins(
        fontSize: 16, fontWeight: FontWeight.w500, color: appWhite),
    titleSmall: GoogleFonts.poppins(
        fontSize: 14, fontWeight: FontWeight.w500, color: appWhite),
    bodyLarge: GoogleFonts.poppins(
        fontSize: 16, fontWeight: FontWeight.w400, color: appWhite),
    bodyMedium: GoogleFonts.poppins(
        fontSize: 14, fontWeight: FontWeight.w400, color: appWhite),
    bodySmall: GoogleFonts.poppins(
        fontSize: 12, fontWeight: FontWeight.w400, color: appWhite),
    labelLarge: GoogleFonts.poppins(
        fontSize: 14, fontWeight: FontWeight.w500, color: appWhite),
    labelMedium: GoogleFonts.poppins(
        fontSize: 12, fontWeight: FontWeight.w500, color: appWhite),
    labelSmall: GoogleFonts.poppins(
        fontSize: 11, fontWeight: FontWeight.w500, color: appWhite),
  ),
  buttonTheme: const ButtonThemeData(
    textTheme: ButtonTextTheme.primary,
    buttonColor: appGray,
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8))),
    disabledColor: appGray,
  ),
);