import 'package:fithub/pages/login_page.dart';
import 'package:material_ui/material_ui.dart';

class RegisterPage extends StatefulWidget {
  const new({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _gap = const SizedBox(height: 8);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top image with logo

            Container(
              height: 240,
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
            ),

            //White containar For Form
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 5, 24, 24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 12)],
              ),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  //Welcome Message
                  const Text(
                    "Create your account",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  _gap,
                  const Text(
                    "Start your gym tracking journey",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  _gap, _gap,
                  //Full Name Field
                  const Text(
                    "Full name",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),
                  _gap,
                  TextField(
                    keyboardType: TextInputType.name,
                    style: const TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      hintText: "Bikesh Khatri",
                      hintStyle: const TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: Color(0xFFE7E5E4),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.blueAccent),
                      ),
                    ),
                  ),
                  _gap,
                  //Email Field
                  const Text(
                    "Email",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  _gap,
                  TextField(
                    keyboardType: TextInputType.emailAddress,
                    style: const TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      hintText: "bikesh@example.com",
                      hintStyle: const TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: Color(0xFFE7E5E4),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.blueAccent),
                      ),
                    ),
                  ),
                  _gap,
                  //Password Field
                  const Text(
                    "Password",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                  _gap,
                  TextField(
                    obscureText: true,
                    style: const TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      hintText: "Create password",
                      hintStyle: const TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: Color(0xFFE7E5E4),
                      suffixIcon: const Icon(
                        Icons.visibility_outlined,
                        size: 18,
                        color: Color(0xFFA8A29E),
                      ),

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.white),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.blueAccent),
                      ),
                    ),
                  ),
                  _gap,
                  //Confirm Password Field
                  const Text(
                    "Confirm password",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                  _gap,
                  TextField(
                    obscureText: true,
                    style: const TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      hintText: "Re-enter password",
                      hintStyle: const TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: Color(0xFFE7E5E4),
                      suffixIcon: const Icon(
                        Icons.visibility_outlined,
                        size: 18,
                        color: Color(0xFFA8A29E),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.white),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.blueAccent),
                      ),
                    ),
                  ),
                  _gap, _gap,
                  // Register button
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF97316),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Register",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  _gap, _gap,
                  Container(
                    alignment: .center,
                    child: Text(
                      "OR",
                      style: TextStyle(fontSize: 11, color: Color(0xFFA8A29E)),
                    ),
                  ),

                  _gap, _gap,
                  //Signin with google
                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFFFAFAF9),
                        foregroundColor: const Color(0xFF44403C),
                        side: const BorderSide(color: Color(0xFFE7E5E4)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: .center,
                        children: [
                          Image.asset(
                            "assets/icons/google_icon.png",
                            height: 29,
                            width: 29,
                          ),
                          const SizedBox(width: 20),
                          const Text(
                            "Continue with Google",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Sign in
                  Row(
                    mainAxisAlignment: .center,
                    children: [
                      const Text(
                        "Already have an account?",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginPage(),
                            ),
                          );
                        },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.only(left: 5),
                        ),
                        child: const Text(
                          "Sign in",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFF97316),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
