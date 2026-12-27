import 'package:fithub/utils/validators.dart';

class RegisterModel {
  // Full name validation
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Full name cannot be empty";
    }
    if (!RegExp(r'^[A-Za-z ]+$').hasMatch(value.trim())) {
      return "Name can only have letters and spaces";
    }
    return null;
  }

  // Email validation
  static String? validateEmail(String? value) => validateEmailAddress(value);

  // Password validation
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password cannot be empty";
    }
    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }

  // Confirm password validation
  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return "Please confirm your password";
    }
    if (value != password) {
      return "Passwords do not match";
    }
    return null;
  }
}
