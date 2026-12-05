import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:e_commerce_app/utils/constants/text_strings.dart';

class HelperFunctions {
  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  static String formatCurrency(double amount) {
    final formatCurrency = NumberFormat.simpleCurrency();
    return formatCurrency.format(amount);
  }

  static void showSnackBar(String message, {Color? color}) {
    Get.snackbar(
      AppTexts.notification,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: color ?? Colors.black87,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
    );
  }

  static Color? getColor(String Value) {
    /// Define your product specific calories here and it will match the attribute calories and show specific.
    if (Value == "Green") {
      return Colors.green;
    } else if (Value == "Red") {
      return Colors.red;
    } else if (Value == "Blue") {
      return Colors.blue;
    } else if (Value == "Yellow") {
      return Colors.yellow;
    } else if (Value == "Orange") {
      return Colors.orange;
    } else if (Value == "Purple") {
      return Colors.purple;
    } else if (Value == "Pink") {
      return Colors.pink;
    } else if (Value == "Brown") {
      return Colors.brown;
    } else if (Value == "Black") {
      return Colors.black;
    } else if (Value == "White") {
      return Colors.white;
    }
    return null;
  }

  static void showSnackerBar(String message, {Color? color}) {
    Get.snackbar(
      AppTexts.notification,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: color ?? Colors.black87,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
    );
  }

  static void showAlertDialog(String title, String message, {Color? color}) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: const Text(AppTexts.ok),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  static void navigationToScreen(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) {
      return text;
    } else {
      return '${text.substring(0, maxLength)}...';
    }
  }

  static bool isDarkMode(BuildContext context) {
    final brightness = MediaQuery.of(context).platformBrightness;
    return brightness == Brightness.dark;
  }

  static Size screenSize() {
    return MediaQuery.of(Get.context!).size;
  }

  static double screenHeight(BuildContext context) {
    return MediaQuery.of(Get.context!).size.height;
  }

  static double screenWidth(BuildContext context) {
    return MediaQuery.of(Get.context!).size.width;
  }

  static String getFormattedDate(DateTime date) {
    final DateFormat formatter = DateFormat('dd MMM yyyy');
    return formatter.format(date);
  }

  static List<T> removeDuplicates<T>(List<T> list, bool Function(T) predicate) {
    return list.where(predicate).toList();
  }

  // ignore: non_constant_identifier_names
  static List<Widget> WrapWidgets(
    List<Widget> widgets,
    int rowSize,
    double spacing,
  ) {
    List<Widget> wrappedWidgets = [];
    for (int i = 0; i < widgets.length; i++) {
      wrappedWidgets.add(widgets[i]);
      if (i < widgets.length - 1) {
        wrappedWidgets.add(SizedBox(width: spacing));
      }
    }
    return wrappedWidgets;
  }
}
