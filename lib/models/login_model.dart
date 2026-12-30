class LoginModel {
  final String email;
  final String password;

  LoginModel({required this.email, required this.password});

  // Email validation
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email cannot be empty";
    }
    if (!RegExp(r'^[\w.+-]+@([\w-]+\.)+[A-Za-z]{2,}$').hasMatch(value)) {
      return "Enter a valid email";
    }
    return null;
  }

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
