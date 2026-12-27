import 'package:material_ui/material_ui.dart';

// Top image with logo, used on login and registration
class AuthHeaderWidget extends StatelessWidget {
  const new({super.key, required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background image
          Image.asset(
            'assets/images/background_pic.png',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),

          // Logo
          Image.asset('assets/icons/logo.png', width: 120, height: 120),
        ],
      ),
    );
  }
}
