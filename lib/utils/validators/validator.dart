import 'package:e_commerce_app/utils/constants/text_strings.dart';

class Validator {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return AppTexts.emailIsRequiredError;
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return AppTexts.emailInvalidError;
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppTexts.passwordIsRequiredError;
    }
    if (value.length < 6) {
      return AppTexts.passwordMinimumLengthError;
    }
    return null;
  }

  static String? validateConfirmPassword(
    String? password,
    String? confirmPassword,
  ) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return AppTexts.confirmPasswordIsRequiredError;
    }
    if (password != confirmPassword) {
      return AppTexts.passwordsDoNotMatchError;
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return AppTexts.nameIsRequiredError;
    }
    return null;
  }

  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return AppTexts.phoneNumberIsRequiredError;
    }
    final phoneRegex = RegExp(r'^\+?[0-9]{7,15}$');
    if (!phoneRegex.hasMatch(value)) {
      return AppTexts.phoneNumberInvalidError;
    }
    return null;
  }
}
