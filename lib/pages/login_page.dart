import 'package:fithub/models/login_model.dart';
import 'package:fithub/pages/dashboard_page.dart';
import 'package:fithub/pages/registration_page.dart';
import 'package:fithub/widgets/auth_header_widget.dart';
import 'package:fithub/widgets/google_button_widget.dart';
import 'package:fithub/widgets/my_button_widget.dart';
import 'package:fithub/widgets/my_text_form_field.dart';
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
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  //Login check
  void login() {
    if (!_globalKey.currentState!.validate()) return;

    final loginModel = LoginModel(
      email: _emailController.text,
      password: _passwordController.text,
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
            const AuthHeaderWidget(height: 357),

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
                    MyTextFormField(
                      controller: _emailController,
                      hintText: "bikesh@gmail.com",
                      validator: LoginModel.validateEmail,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    _gap,
                    //Password Field
                    const Text(
                      "Password",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    _gap,
                    MyTextFormField(
                      controller: _passwordController,
                      hintText: "••••••••",
                      validator: LoginModel.validatePassword,
                      isObscure: true,
                      borderColor: Colors.white,
                      suffixIcon: const Icon(
                        Icons.visibility_outlined,
                        size: 18,
                        color: Color(0xFFA8A29E),
                      ),
                      suffixIconConstraints: const BoxConstraints(
                        minWidth: 44,
                        minHeight: 40,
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
                    MyButtonWidget(text: "Sign in", onPressed: login),
                    _gap, _gap,
                    //Or
                    Container(
                      alignment: .center,
                      child: Text(
                        "OR",
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFFA8A29E),
                        ),
                      ),
                    ),

                    _gap, _gap,
                    //Signin with google
                    GoogleButtonWidget(onPressed: () {}),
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
