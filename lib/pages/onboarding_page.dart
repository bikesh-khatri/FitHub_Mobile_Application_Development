import 'package:fithub/pages/login_page.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _gap = const SizedBox(height: 8);
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Go to login page
  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  // Next / Get Started button
  void onButtonPressed() {
    if (_currentPage == 2) {
      goToLogin();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  // Common layout for each screen
  Widget buildPage(
    String image,
     double fadeEnd, 
     String title, 
     String message) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Background image
        Image.asset(image, fit: BoxFit.fitWidth, alignment: Alignment.topCenter),

        // Fade to black at the bottom for the text
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: const [Colors.transparent, Colors.black],
              stops: [fadeEnd - 0.2, fadeEnd],
            ),
          ),
        ),

        // Title and message
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 120),
            child: Column(
              mainAxisAlignment: .end,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                _gap,
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, color: Colors.white70),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Three screens
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            children: [
              // Screen 1
              buildPage(
                'assets/images/onboarding_1.png',
                0.62,
                "Track Your Workouts",
                "Log every set and rep in one place.",
              ),

              // Screen 2
              buildPage(
                'assets/images/onboarding_2.png',
                0.78,
                "Build Your Strength",
                "Stay consistent and get stronger every week.",
              ),

              // Screen 3
              buildPage(
                'assets/images/onboarding_3.png',
                0.69,
                "See Your Progress",
                "Watch how far you've come and keep going.",
              ),
            ],
          ),

          // Logo, skip button, dots and bottom button
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 5, 24, 24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      // Logo
                      Image.asset(
                        'assets/icons/logo.png',
                        width: 80,
                        height: 80,
                      ),

                      // Skip button
                      TextButton(
                        onPressed: goToLogin,
                        style: TextButton.styleFrom(backgroundColor: Colors.black38),
                        child: const Text(
                          "Skip",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),

                  // Page indicator
                  Row(
                    mainAxisAlignment: .center,
                    children: [
                      for (int i = 0; i < 3; i++)
                        Container(
                          width: 8,
                          height: 8,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: i == _currentPage
                                ? const Color(0xFFF97316)
                                : Colors.white54,
                          ),
                        ),
                    ],
                  ),
                  _gap, _gap,

                  // Next / Get Started button
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: onButtonPressed,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF97316),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        _currentPage == 2 ? "Get Started" : "Next",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}