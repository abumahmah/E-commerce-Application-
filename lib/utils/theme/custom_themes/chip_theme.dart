import 'package:flutter/material.dart';

class AppChipTheme {
  AppChipTheme._();

  static final ChipThemeData lightChipTheme = ChipThemeData(
    checkmarkColor: Colors.white,
    selectedColor: Colors.green,
    disabledColor: Colors.grey.shade200,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    labelStyle: const TextStyle(fontSize: 14, color: Colors.black),
    secondaryLabelStyle: const TextStyle(fontSize: 14, color: Colors.white),
    backgroundColor: Colors.grey.shade100,
    brightness: Brightness.light,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(8)),
    ),
  );

  static final ChipThemeData darkChipTheme = ChipThemeData(
    checkmarkColor: Colors.black,
    selectedColor: Colors.green,
    disabledColor: Colors.grey.shade800,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    labelStyle: const TextStyle(fontSize: 14, color: Colors.white),
    secondaryLabelStyle: const TextStyle(fontSize: 14, color: Colors.black),
    backgroundColor: Colors.grey.shade900,
    brightness: Brightness.dark,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(8)),
    ),
  );
}
