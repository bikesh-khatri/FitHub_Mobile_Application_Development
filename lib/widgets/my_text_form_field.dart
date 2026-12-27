import 'package:material_ui/material_ui.dart';

class MyTextFormField extends StatefulWidget {
  const new({
    super.key,
    required this.controller,
    required this.hintText,
    required this.validator,
    this.keyboardType,
    this.isObscure = false,
    this.borderColor = Colors.grey,
    this.suffixIconConstraints,
  });

  final TextEditingController controller;
  final String hintText;
  final FormFieldValidator<String> validator;
  final TextInputType? keyboardType;
  final bool isObscure;
  final Color borderColor;
  final BoxConstraints? suffixIconConstraints;

  @override
  State<MyTextFormField> createState() => _MyTextFormFieldState();
}

class _MyTextFormFieldState extends State<MyTextFormField> {
  // Password fields start hidden
  late bool _isHidden = widget.isObscure;

  // Eye icon tapped
  void _toggleVisibility() {
    setState(() {
      _isHidden = !_isHidden;
    });
  }

  // Eye icon, only used for password fields
  Widget _buildEyeIcon() {
    return Tooltip(
      message: _isHidden ? "Show password" : "Hide password",
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _toggleVisibility,
        child: Icon(
          _isHidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          size: 18,
          color: const Color(0xFFA8A29E),
        ),
      ),
    );
  }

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
      controller: widget.controller,
      validator: widget.validator,
      keyboardType: widget.keyboardType,
      obscureText: _isHidden,
      // Keep passwords out of keyboard suggestions even when shown
      autocorrect: !widget.isObscure,
      enableSuggestions: !widget.isObscure,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: const Color(0xFFE7E5E4),
        suffixIcon: widget.isObscure ? _buildEyeIcon() : null,
        suffixIconConstraints: widget.suffixIconConstraints,
        enabledBorder: _border(widget.borderColor),
        errorBorder: _border(Colors.red),
        focusedErrorBorder: _border(Colors.red),
        focusedBorder: _border(Colors.blueAccent),
      ),
    );
  }
}
