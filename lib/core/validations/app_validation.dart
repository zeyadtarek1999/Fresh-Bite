import 'package:easy_localization/easy_localization.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';

class AppValidator {
  static noValidation() {
    return null;
  }

  static String? addressValidation(String? address) {
    if (address == null || address.isEmpty) {
      return LocaleKeys.addressRequired.tr();
    }
    return null;
  }

  static String? zipCodeValidation(String? zipCode) {
    if (zipCode == null || zipCode.isEmpty) {
      return LocaleKeys.zipCodeRequired.tr();
    }
    if (!RegExp(r'^\d{5}(-\d{4})?$').hasMatch(zipCode)) {
      return LocaleKeys.enterValidZipCode.tr();
    }
    return null;
  }

  static String? emailValidation(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.enterEmailRequired.tr();
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return LocaleKeys.enterValidEmail.tr();
    }
    return null;
  }

  static String? passwordValidation(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.enterPasswordRequired.tr();
    }
    if (value.length < 8) {
      return LocaleKeys.passwordTooShort.tr();
    }
    return null;
  }

  static String? phoneValidation(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.enterPhoneRequired.tr();
    }
    if (!RegExp(r'^[0-9]{10,15}$').hasMatch(value)) {
      return LocaleKeys.enterValidPhone.tr();
    }
    return null;
  }

  static String? nameValidation(String? name) {
    if (name == null || name.isEmpty) {
      return LocaleKeys.enterNameRequired.tr();
    }
    return null;
  }

  static String? confirmPasswordValidation(String? value, String password) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.confirmPasswordRequired.tr();
    }
    if (value != password) {
      return LocaleKeys.passwordsDoNotMatch.tr();
    }
    return null;
  }
}
