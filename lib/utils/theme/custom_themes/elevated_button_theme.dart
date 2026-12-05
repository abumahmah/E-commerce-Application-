import 'package:flutter/material.dart';

class App_elevatedButtonThemes {
  App_elevatedButtonThemes._();

  static const ElevatedButtonThemeData lightElevatedButtonTheme =
      ElevatedButtonThemeData(
        style: ButtonStyle(
          elevation: WidgetStatePropertyAll<double>(0),
          backgroundColor: WidgetStatePropertyAll<Color>(Colors.green),
          foregroundColor: WidgetStatePropertyAll<Color>(Colors.white),
          textStyle: WidgetStatePropertyAll<TextStyle>(
            TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      );

  static const ElevatedButtonThemeData darkElevatedButtonTheme =
      ElevatedButtonThemeData(
        style: ButtonStyle(
          elevation: WidgetStatePropertyAll<double>(0),
          backgroundColor: WidgetStatePropertyAll<Color>(Colors.green),
          foregroundColor: WidgetStatePropertyAll<Color>(Colors.white),
          textStyle: WidgetStatePropertyAll<TextStyle>(
            TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      );
}
