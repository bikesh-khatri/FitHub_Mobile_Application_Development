import 'package:fithub/models/register_model.dart';
import 'package:fithub/pages/login_page.dart';
import 'package:fithub/widgets/auth_header_widget.dart';
import 'package:fithub/widgets/google_button_widget.dart';
import 'package:fithub/widgets/my_button_widget.dart';
import 'package:fithub/widgets/my_text_form_field.dart';
import 'package:material_ui/material_ui.dart';

class RegisterPage extends StatefulWidget {
  const new({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _gap = const SizedBox(height: 8);

  //key
  final _globalKey = GlobalKey<FormState>();

  //controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  //Register check
  void register() {
    if (!_globalKey.currentState!.validate()) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top image with logo
            const AuthHeaderWidget(height: 240),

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
                    MyTextFormField(
                      controller: _nameController,
                      hintText: "Bikesh Khatri",
                      validator: RegisterModel.validateName,
                      keyboardType: TextInputType.name,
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
                    MyTextFormField(
                      controller: _emailController,
                      hintText: "bikesh@example.com",
                      validator: RegisterModel.validateEmail,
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
                      hintText: "Create password",
                      validator: RegisterModel.validatePassword,
                      isObscure: true,
                      borderColor: Colors.white,
                      suffixIcon: const Icon(
                        Icons.visibility_outlined,
                        size: 18,
                        color: Color(0xFFA8A29E),
                      ),
                    ),
                    _gap,
                    //Confirm Password Field
                    const Text(
                      "Confirm password",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    _gap,
                    MyTextFormField(
                      controller: _confirmPasswordController,
                      hintText: "Re-enter password",
                      validator: (value) =>
                          RegisterModel.validateConfirmPassword(
                            value,
                            _passwordController.text,
                          ),
                      isObscure: true,
                      borderColor: Colors.white,
                      suffixIcon: const Icon(
                        Icons.visibility_outlined,
                        size: 18,
                        color: Color(0xFFA8A29E),
                      ),
                    ),
                    _gap, _gap,
                    // Register button
                    MyButtonWidget(text: "Register", onPressed: register),
                    _gap, _gap,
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
            ),
          ],
        ),
      ),
    );
  }
}
