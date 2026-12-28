import 'package:material_ui/material_ui.dart';

class GoogleButtonWidget extends StatelessWidget {
  const new({super.key, required this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: const Color(0xFFFAFAF9),
          foregroundColor: const Color(0xFF44403C),
          side: const BorderSide(color: Color(0xFFE7E5E4)),
          shape: RoundedRectangleBorder(borderRadius: .circular(12)),
        ),
        child: Row(
          mainAxisAlignment: .center,
          children: [
            Image.asset("assets/icons/google_icon.png", height: 29, width: 29),
            const SizedBox(width: 20),
            const Text(
              "Continue with Google",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
