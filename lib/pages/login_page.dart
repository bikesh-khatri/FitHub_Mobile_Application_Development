
import 'package:fithub/models/login_model.dart';
import 'package:fithub/pages/dashboard_page.dart';
import 'package:fithub/pages/registration_page.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _gap = const SizedBox(height: 8);

  //key
  final _globalKey = GlobalKey<FormState>();

  //controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  //Login check
  void login() {
    if (!_globalKey.currentState!.validate()) return;

    final loginModel = LoginModel(
      emailController.text,
      passwordController.text,
    );

    if (loginModel.isCorrect()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const DashboardPage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Incorrect email or password")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top image with logo

            SizedBox(
              height: 357,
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
              child: Form(
                key: _globalKey,
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    //Welcome Message
                    const Text(
                      "Welcome Back",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),

                    _gap,
                    const Text(
                      "Sign in to access your workout logs",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    _gap, _gap,
                    //Email Field
                    const Text(
                      "Email",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color.fromARGB(255, 0, 0, 0),
                      ),
                    ),
                    _gap,
                    TextFormField(
                      controller: emailController,
                      validator: LoginModel.validateEmail,
                      keyboardType: TextInputType.emailAddress,
                      style: const TextStyle(fontSize: 14),
                      decoration: InputDecoration(
                        hintText: "bikesh@gmail.com",
                        hintStyle: const TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Color(0xFFE7E5E4),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.grey),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.red),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.red),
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
                    TextFormField(
                      controller: passwordController,
                      validator: LoginModel.validatePassword,
                      obscureText: true,
                      style: const TextStyle(fontSize: 14),
                      decoration: InputDecoration(
                        hintText: "••••••••",
                        hintStyle: const TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Color(0xFFE7E5E4),
                        suffixIcon: const Icon(
                          Icons.visibility_outlined,
                          size: 18,
                          color: Color(0xFFA8A29E),
                        ),
                        suffixIconConstraints: const BoxConstraints(
                          minWidth: 44,
                          minHeight: 40,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.white),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.red),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.red),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.blueAccent),
                        ),
                      ),
                    ),
                    // Forgot password
                    Container(
                      width: double.infinity,
                      alignment: .centerEnd,
                      child: TextButton(
                        onPressed: () {},
                        child: const Text(
                          "Forgot password?",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
                    _gap,
                    // Sign in button
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF97316),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Sign in",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    _gap, _gap,
                    //Or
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
                    _gap,
                    // Register
                    Row(
                      mainAxisAlignment: .center,
                      children: [
                        const Text(
                          "New to FitHub?",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const RegisterPage(),
                              ),
                            );
                          },

                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.only(left: 5),
                            minimumSize: const Size(0, 40),
                          ),
                          child: const Text(
                            "Register",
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
            ),
          ],
        ),
      ),
    );
  }
}
