import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  textTheme: TextTheme(
    // displayLarge uses the Pepperidge Script custom font (size 46)
    displayLarge: const TextStyle(
      fontFamily: 'PepperidgeScript',
      fontSize: 46,
      fontWeight: FontWeight.w400,
    ),
    // headlineMedium kept as before using GoogleFonts
    headlineMedium: GoogleFonts.aboreto(
      fontSize: 44,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.75,
    ),
    // headlineSmall using a Google Font at size 20
    headlineSmall: GoogleFonts.lato(
      fontSize: 20,
      fontWeight: FontWeight.w500,
    ),
    bodyMedium: GoogleFonts.acme(
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
  ),
  appBarTheme: const AppBarTheme(
    color: Colors.lightBlue,
    iconTheme: IconThemeData(color: Colors.white),
  ),
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.blue.shade100,
    brightness: Brightness.light,
  ),
  // Text button theme: deepOrange background + rounded corners
  textButtonTheme: TextButtonThemeData(
    style: ButtonStyle(
      backgroundColor: MaterialStateProperty.all(Colors.deepOrange),
      shape: MaterialStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  ),
  // Navigation bar theme: red background
  navigationBarTheme: const NavigationBarThemeData(
    backgroundColor: Colors.red,
  ),
);