import 'package:fithub/models/onboarding_model.dart';
import 'package:fithub/pages/login_page.dart';
import 'package:fithub/widgets/my_button_widget.dart';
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

  // Data for each screen
  final List<OnboardingModel> _pages = const [
    OnboardingModel(
      image: 'assets/images/onboarding_1.png',
      fadeEnd: 0.62,
      title: "Track Your Workouts",
      message: "Log every set and rep in one place.",
    ),
    OnboardingModel(
      image: 'assets/images/onboarding_2.png',
      fadeEnd: 0.78,
      title: "Build Your Strength",
      message: "Stay consistent and get stronger every week.",
    ),
    OnboardingModel(
      image: 'assets/images/onboarding_3.png',
      fadeEnd: 0.69,
      title: "See Your Progress",
      message: "Watch how far you've come and keep going.",
    ),
  ];

  bool get _isLastPage => _currentPage == _pages.length - 1;

  // Go to login page
  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  // Next / Get Started button
  void onButtonPressed() {
    if (_isLastPage) {
      goToLogin();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  // Common layout for each screen
  Widget _buildPage(OnboardingModel page) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Background image
        Image.asset(
          page.image,
          fit: BoxFit.fitWidth,
          alignment: Alignment.topCenter,
        ),

        // Fade to black at the bottom for the text
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: const [Colors.transparent, Colors.black],
              stops: [page.fadeEnd - 0.2, page.fadeEnd],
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
                  page.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                _gap,
                Text(
                  page.message,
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
          // Onboarding screens
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            children: [for (final page in _pages) _buildPage(page)],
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
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.black38,
                        ),
                        child: const Text(
                          "Skip",
                          style: TextStyle(
                            fontFamily: 'Poppins',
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
                      for (int i = 0; i < _pages.length; i++)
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
                  MyButtonWidget(
                    text: _isLastPage ? "Get Started" : "Next",
                    onPressed: onButtonPressed,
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
