// Email validation shared by login and registration
String? validateEmailAddress(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Email cannot be empty";
  }
  if (!RegExp(r'^[\w.+-]+@([\w-]+\.)+[A-Za-z]{2,}$').hasMatch(value)) {
    return "Enter a valid email";
  }
  return null;
}
