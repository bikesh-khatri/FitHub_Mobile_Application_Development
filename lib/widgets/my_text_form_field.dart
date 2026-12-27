import 'package:material_ui/material_ui.dart';

class MyTextFormField extends StatelessWidget {
  const new({
    super.key,
    required this.controller,
    required this.hintText,
    required this.validator,
    this.keyboardType,
    this.isObscure = false,
    this.borderColor = Colors.grey,
    this.suffixIcon,
    this.suffixIconConstraints,
  });

  final TextEditingController controller;
  final String hintText;
  final FormFieldValidator<String> validator;
  final TextInputType? keyboardType;
  final bool isObscure;
  final Color borderColor;
  final Widget? suffixIcon;
  final BoxConstraints? suffixIconConstraints;

  // Same rounded border for every state, only the color changes
  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      obscureText: isObscure,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: const Color(0xFFE7E5E4),
        suffixIcon: suffixIcon,
        suffixIconConstraints: suffixIconConstraints,
        enabledBorder: _border(borderColor),
        errorBorder: _border(Colors.red),
        focusedErrorBorder: _border(Colors.red),
        focusedBorder: _border(Colors.blueAccent),
      ),
    );
  }
}
