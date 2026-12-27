import 'package:fithub/utils/validators.dart';

class LoginModel {
  final String email;
  final String password;

  LoginModel({required this.email, required this.password});

  // Email validation
  static String? validateEmail(String? value) => validateEmailAddress(value);

  // Password validation
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password cannot be empty";
    }
    return null;
  }

  // Hardcoded login check
  bool isCorrect() {
    return email == "bikki@gmail.com" && password == "bikki123";
  }
}
